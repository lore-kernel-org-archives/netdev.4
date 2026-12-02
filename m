Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227904;
	b=biMi8rg6GsYkTGDlBGbL0st7O1N0drQukB19L6UT1RxBSTCBzl4+YlmVvpyP9pNkoCgo
	 BvwT/FKfPrl0qmkJ9Y75Z1MPexGHOw/GMQF2xvkhr6X1VnpHgR5Lzkq+xMeOdk7L+jGmh
	 qaYGEVIGpUdL9lBGTXvRKAi/O35que10/FSgKY0tkXunwAGMljzQEeI5pNJXA38nRACRb
	 td7/wj+K6Cd3+MzXIkiRfySASjUZVZOuV5GzYY+0s+GjVhTuNKaukgd9wc/2P7zdIIioc
	 PxpvNad6tess66Z+ss3pZDmPQv49fJmUbJC2Sl+0eR88F8kGEpB06amtyzfsC1GukwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227904;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=92vj4alqR/EKQXratf1/nSLDl7+4Visv8/J7e2GwCs4=;
	b=iFbVHPySVXqFDsnwXjAs34n5UMVGV258Jdw8WAWsHef5qof6PLbtrXNs3n0HLNqbidy6
	 nFda2eL6GMq2ezmctKhllDwmC+C9USUNE9fUIXWQvMX81Wih26+ZQCebjPwSXUhqFe+pc
	 vk3BtQEpkUQQjfgIdLdISRIGb5D+CuOn/wD/qfyORrPmVWoDqXFC5VO2nZ2NMw1CsGteS
	 G2bkxMrU5guNSbcPm8b/9HaAqj96RbKR12Fz4BzuOtVND9x7rfq7Bq2WhorhQ1hejl1FO
	 VKj7NWYmRilUQwmQHDaoJa0ge0LIDRp13N+bx3qWgVv0ahepqFs2doycn6erHtJkFNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OA3JAr9c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E538D606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 16:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OA3JAr9c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796227903;
	b=bF/adLB3gxlQnCQQm9hQlOLlmrJVy5SfiP5GTax4O5mShMlRN1TAMsPEnkFGvBmXkFuy
	 yIVypp2j7sqtaKxvsZVnhKHOhIpxiedZVibnVBR5PDgWo3nKpcfiNF/QjImDtK0wb/5pX
	 AVxeoaNYEMKd1tU6EcAFjmCxUizTBL3/jl8uVx56x/pl6qN0GHZA3k2T6vAqgsEU5ajKX
	 +s+ojrd+VC5lUO6yJQoY0WfLxBG5RtrvqN8gJ6LnIdiKrJ+Ho5cJHBihT2C5NTGlLYh8k
	 G1RELiztAOsKyvoCCnD0MWaF6HsT/L1i/bKilXqbyB7AxruAVNgHKmnxrrB2uXIyrIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227903;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=92vj4alqR/EKQXratf1/nSLDl7+4Visv8/J7e2GwCs4=;
	b=1glvQPxpxxDnBwt6FHp7bYGqjQLFcMAqFnXLYdA96PoLSDjdSrvy7eMOppx0L/DgNwQb
	 pjY2xLu51+AtL7gKLUzNr+GvZ/a/uaWaNiJPZ3jg2lGNS2kX311iGr0p41v2Q7OdQNQUv
	 CM0+A6Wb1k3IoC3R34rZIf7VzP18dz+XT94ryVLROEWIMtnsyN1fyRuoEw+2lfh0qT3o5
	 aOGYS7Oh84KZtEuTb/dFwQjtrDuPXwZEuoMgQ9yPkg1B8Z7MA6Tj6bQAh1aUUg3yJgbu2
	 IVVhiAFVgh0EoVEgh+/absgBBoZmhe9w9WJvaim+z3fRzdtNtwjJKzx3JBQTW88ZCjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 498D41F00896;
	Wed,  2 Dec 2026 16:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227903;
	bh=92vj4alqR/EKQXratf1/nSLDl7+4Visv8/J7e2GwCs4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OA3JAr9cVXKnCSe+sw0DiNvdkPWGMOT6LHVRFiAdXW85iAQMrfKjgBwstIVzkqbpT
	 vxvir7XDBWyJbLkOGzTiL6pTTWabHk/3Sir38ddyh4gROkiweVJYeDZM2tf4iJClhx
	 ljFW35FKrGy2WfYWbMbUZ+BomTf1ZWr329s2YhKWU8nsYu95u2fJHZsUUbb41kZohZ
	 rPi+0dBgLzRshu2yIC45TNeS2zRZ82Sao1OL5+mXQKuddKuXrQ6/o1sLqSz1OGeYS9
	 mhs9BaKDt2YTapDy06gjlp/iCWsApmLpcvRHVL0Bdp+GxkZhM0zCdHuDojri8O5EU1
	 VE9MzCFUGLOsQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9DCAE4F4D5;
	Wed,  2 Dec 2026 16:11:42 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Wed, 02 Dec 2026 19:11:41 +0300
Subject: [PATCH ethtool] ethtool: let energy-detect-power-down on use the
 default TX interval
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-edpd-default-v1-1-50ef70d3ca34@wizle.tech>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMQQqDMBREryKzbkBt1dKrFBepf6K/iJEkloJ49
 6btZuAxvLcjMigjbsWOwJdG9UuG6lRgmOwy0qhkRl3WbZXHUFYxQme3OZnyehbnpGtoL8jKGuj
 0/cvdwTQl72f0/yNujyeH9I3hOD5Qm5sReQAAAA==
X-Change-ID: 20261202-edpd-default-083dffd75ea4
To: Michal Kubecek <mkubecek@suse.cz>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796227902; l=2688;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=uIEooIbTc2mXR5lWq+EggO+0ll3XzA7CVycNhQuA5oU=;
 b=HaqqrHTabvkTrWXSKEmaz/XomVt2Wy1349cAdqgONROoWFpTpMSEtuil5tHVle7qB48ppLZNy
 mseeI60GoJpCSgmXfjuX+7Nw4PEtPPs/r4mP8/6A6Tv5WC9c/9Nsssc
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 7bit

From: Anatoliy Oleinikov <admin@wizle.tech>

Without msecs, "--set-phy-tunable DEV energy-detect-power-down on" is
meant to send the default TX interval, ETHTOOL_PHY_EDPD_DFLT_TX_MSECS
(0xffff), as the man page describes. The range check of the interval
rejects that value as above 65533 first, so EDPD can only be turned on
with an explicit msecs, and drivers that take only the default interval
cannot be turned on at all. An explicit msecs of 65534, which is
ETHTOOL_PHY_EDPD_NO_TX, passes the check instead and turns the TX pulses
off.

Check the range only when msecs is given, and reject 65534 as well.

Fixes: e5684313dbf1 ("ethtool: implement support for Energy Detect Power Down")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
Tested on an RTL8214FC, whose driver takes only the default interval
and off: "energy-detect-power-down on" failed with "'msecs' max value is
65533." before and turns EDPD on with this patch; "on msecs 65534" is
rejected now.
---
 ethtool.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/ethtool.c b/ethtool.c
index 30a1d97..6c02f3d 100644
--- a/ethtool.c
+++ b/ethtool.c
@@ -5699,7 +5699,7 @@ static int do_set_phy_tunable(struct cmd_context *ctx)
 	u8 ds_changed = 0, ds_has_cnt = 0, ds_enable = 0;
 	u8 fld_changed = 0, fld_enable = 0;
 	u8 fld_msecs = ETHTOOL_PHY_FAST_LINK_DOWN_ON;
-	u8 edpd_changed = 0, edpd_enable = 0;
+	u8 edpd_changed = 0, edpd_enable = 0, edpd_has_msecs = 0;
 	u16 edpd_tx_interval = ETHTOOL_PHY_EDPD_DFLT_TX_MSECS;
 	u8 scp_changed = 0, scp_enable = 0;
 	u8 lpf_bw_changed = 0;
@@ -5719,7 +5719,8 @@ static int do_set_phy_tunable(struct cmd_context *ctx)
 				    &edpd_enable)) {
 		edpd_changed = 1;
 		if (edpd_enable)
-			parse_named_u16(ctx, "msecs", &edpd_tx_interval);
+			edpd_has_msecs = parse_named_u16(ctx, "msecs",
+							 &edpd_tx_interval);
 	} else if (parse_named_bool(ctx, "short-cable-preset", &scp_enable)) {
 		scp_changed = 1;
 	} else if (parse_named_u32(ctx, "lpf-bandwidth", &lpf_bw)) {
@@ -5755,7 +5756,8 @@ static int do_set_phy_tunable(struct cmd_context *ctx)
 			edpd_tx_interval = ETHTOOL_PHY_EDPD_DISABLE;
 		else if (edpd_tx_interval == 0)
 			edpd_tx_interval = ETHTOOL_PHY_EDPD_NO_TX;
-		else if (edpd_tx_interval > ETHTOOL_PHY_EDPD_NO_TX) {
+		else if (edpd_has_msecs &&
+			 edpd_tx_interval >= ETHTOOL_PHY_EDPD_NO_TX) {
 			fprintf(stderr, "'msecs' max value is %d.\n",
 				(ETHTOOL_PHY_EDPD_NO_TX - 1));
 			exit_bad_args();

---
base-commit: bae2dbda89883ba47a8c6e3d1533aaff4f9b3e8f
change-id: 20261202-edpd-default-083dffd75ea4

Best regards,
--  
Anatoliy Oleinikov <admin@wizle.tech>


