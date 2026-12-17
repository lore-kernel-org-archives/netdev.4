Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523846;
	b=QsU0fGI0w0XinxonWMwxHUKnHFnsywhrrJqYuIVLe/2jm4CuVDAQbKKBqqXjaPa+4G3M
	 mLQZEfnfoEl2hetRTqTL99ii0X13eBEeTsDKAd69yt+JlUfvhdH0n1mc6tg8OEeQzTGVl
	 ca7bnnIAMM8I+JPQIPUyusMNBbh8T33ka5JxKG0MbPNHGA7TiC8UanAvO8GZOfbeATo9X
	 j6E4hOodOETZ84e40XZKsQPtDk5hmNwx2uch3/42D52Mu8rr42QcAUDqkTgh6vF9+hM1H
	 /s6mnAXYz/KGwXQMbWD1Ni08KF6RT+pty01Fy7I5d/aADTsQBu1mOkJnAX+jnz+jW5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523846;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eh9fKi96hFulswWl8978ZkfrnbvzkeGDuhAmabF2JcI=;
	b=XOKSxOL98z9kKKELRmGjYqIpJjOf+nRcmej6xGv0EZsI+ywR1CJgnoC36AxZXGcjDQ8p
	 I0TV4CboGDmYBr+N0478nGM7nX7AMNosnpD9IDye4hJFEZSOCUlF0JxGXb32iOjPE6YbW
	 YwltzfnXoCOA5eUPCXxd9rWmaAdMqnbo4AfRq7naTP5Qv+3/NJWjYJnhiW11ldqa+NZed
	 x/ddw405tVXXwZcVcQXRadAa/FbMtnceg7RLIlbOFwVAxQoFnX+tjqRrlbSieyQVlzJr4
	 CyofzJUs6EJ09CeAsu92cgFXyzN79Usj9ULAYTB0L19bbp2znQ6UBpux2NxYU2IZIPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHuIiBOQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F14606A687
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHuIiBOQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54C421F000DC;
	Thu, 17 Dec 2026 16:01:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523265;
	bh=Eh9fKi96hFulswWl8978ZkfrnbvzkeGDuhAmabF2JcI=;
	h=From:To:Cc:Subject:Date;
	b=HHuIiBOQyCLhImADzWiOPsecPXnjAlphdKrgqaMVqbVG3z5SmrO5icSFXThDKaKDW
	 NEImoJdHALwbx8GwIKcqxVEZCCNBl4RgwSSgyRiuDEuKeISp4xoF4C31z8SO3DPTFs
	 Kw9U+XT4+JOX77NXPyaolO7REK9pY5W8R06m5mYL1FMjx1jG5kGblhwSzxfzkk14PW
	 QdUkyZ/gJwHDtGt+movP17AfnXjQcCiP/OZeQE1EpFDoEK/ZHO5+46PGg/Y1JzMDSJ
	 K2cyYoGYCkwyVWz2vbBOf+sk43uKmgbxU6SYdEZ8ODKotHQWl4bn/AMojEr4kwcWg1
	 URWZScX73IXOg==
From: Eric Dumazet <edumazet@kernel.org>
To: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH net] net/sched: pie: do not let prob exceed MAX_PROB
Date: Thu, 17 Dec 2026 17:01:00 +0100
Message-ID: <20261217160100.823430-1-edumazet@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Blamed commit changed MAX_PROB from U64_MAX to U64_MAX >> 8, but
pie_calculate_probability() still relies on a u64 wrap to detect that
vars->prob went over its maximum value.

vars->prob can then grow up to 256 times MAX_PROB when the queue delay
stays above the target. This has two effects:

- tc -s qdisc reports a wrong probability for pie, because
  pie_dump_stats() shifts vars->prob left by 8 bits.

- Packets are dropped for a longer time after the congestion is over,
  because vars->prob has to decay from a much higher value.

Compare vars->prob to MAX_PROB instead.

Discovered by an AI code review agent (Sashiko).

Reproduced on a kernel without debugging changes, with pie or fq_pie
under a 500kbit tbf on a dummy device: send 1 Mbit of traffic for 60
seconds, then change the tbf rate to 10mbit and send 3.6 Mbit of
traffic in 12 packet bursts.

Before this patch, the probability reported for pie wrapped 5 times,
and fq_pie dropped 132 packets in 4 seconds after the rate change.
After this patch, there is no wrap, and fq_pie dropped 22 packets in
1.5 seconds. tc-testing pie and fq_pie tests pass.

Fixes: 105e808c1da2 ("pie: remove pie_vars->accu_prob_overflows")
Link: https://lore.kernel.org/netdev/179554612514.3135.4817357528010046097@kernel.org/
Cc: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
---
 net/sched/sch_pie.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sched/sch_pie.c b/net/sched/sch_pie.c
index 6b1ac5c543f8e5a42c07fb7106f55bb8ee6343c8..4da93eb500901f7cfe00b652061cf83f8794239a 100644
--- a/net/sched/sch_pie.c
+++ b/net/sched/sch_pie.c
@@ -378,7 +378,7 @@ void pie_calculate_probability(struct pie_params *params, struct pie_vars *vars,
 
 	if (delta > 0) {
 		/* prevent overflow */
-		if (vars->prob < oldprob) {
+		if (vars->prob > MAX_PROB) {
 			WRITE_ONCE(vars->prob, MAX_PROB);
 			/* Prevent normalization error. If probability is at
 			 * maximum value already, we normalize it here, and
-- 
2.53.0

