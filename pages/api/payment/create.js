import { createServerSupabase } from '../../../lib/supabase'
import { createCheckoutSession } from '../../../lib/polar'

export default async function handler(req, res) {
  if (req.method !== 'POST') {
    return res.status(405).json({ error: 'Method not allowed' })
  }

  try {
    const authHeader = req.headers.authorization
    if (!authHeader) {
      return res.status(401).json({ error: 'Unauthorized' })
    }

    const token = authHeader.replace('Bearer ', '')
    const supabase = createServerSupabase()

    const { data: { user }, error: authError } = await supabase.auth.getUser(token)
    if (authError || !user) {
      return res.status(401).json({ error: 'Invalid token' })
    }

    // 이 엔드포인트는 월간 구독 결제 전용이다. 상품 ID와 productType은 클라이언트 값을 믿지 않고
    // 서버 환경변수로 고정한다. (예전에는 클라이언트가 보낸 priceId를 그대로 써서, 더 싼 다른
    // Polar 상품으로 결제하고도 구독 웹훅이 is_premium을 켜 주는 우회가 가능했다.)
    const productId = process.env.POLAR_MONTHLY_PRODUCT_ID || process.env.NEXT_PUBLIC_POLAR_MONTHLY_PRODUCT_ID
    const productType = 'subscription'

    if (!productId) {
      console.error('Missing POLAR_MONTHLY_PRODUCT_ID / NEXT_PUBLIC_POLAR_MONTHLY_PRODUCT_ID')
      return res.status(500).json({ error: '결제 상품 설정이 누락되었습니다.' })
    }

    const appUrl = process.env.NEXT_PUBLIC_APP_URL || 'http://localhost:3000'

    // Create Polar checkout session
    const session = await createCheckoutSession({
      productId,
      successUrl: `${appUrl}/payment/success?checkout_id={CHECKOUT_ID}`,
      customerEmail: user.email,
      metadata: {
        userId: user.id,
        productType,
      },
    })

    return res.status(200).json({
      checkoutUrl: session.url,
      sessionId: session.id,
    })

  } catch (error) {
    console.error('Payment error:', error)
    return res.status(500).json({ error: 'Failed to create payment session' })
  }
}