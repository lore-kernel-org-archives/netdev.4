Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798921116;
	b=hOQCqB6pc/Ofd36cja8vxleWR//gpzSQJJbIe42AFJpYrfz+7RBeEd8kPrEQ/rX6OJSp
	 gJSOjUVmppWwBDOUYe2OqJ/q2qC72xJUGL923WOlkU6p2nsNFdAmJySXfMvkBAucLNK3l
	 IHzbRJJrqSIbz8OloVNck2XVdnw+tQsXMVr4vZ8QtuoRUJO9fM+viKvLwBiZ19GbPSgAx
	 quN9MqZl4eoXXtgbRw+/BHLbjXtgSrlgzqkk//lT11SXtvntHlupIFTqSRl9ceTD30p14
	 N+Chs7735NqVZTeuN371MNWnSPb/jW1Uviob785vBVQ4NFU8bXlFZJuL/NDmMBJMORw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798921116;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pocpa3FV5oJ5tq3ExC6wi62sWcaVN+8lq6NvM4CZAV4=;
	b=hRJ+6JQLhqzGpgTGyZe+0AO3LnD3S4ysfdGNnS+1OhP4dMOzb7xSbz+dav69bskWZtou
	 iHQmqj+U3YtbOGhrR2JsgIbkT2JiB3i3meFy6H6ehdmLJOd27DsiRGMkup1jE2PxhhsuL
	 vhLzUz//yYKk7k7Y2xI62HLJfb7byo/LtV4B7INN3fOuHHtuMOPmGSpDNO3x9q8osbEyq
	 Y+qIYkmo7kicUaWVHG2SiLj5nUGgSl/XvoKq4HCTgs8mYHh2jaVrMj168cFQICc781oMH
	 5YL5BeHt/CrOfZsotP5GxT4PJ8nMwAPaVdNConm7nPCZCHonoRjXgy9v0QTlTPWNYbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=feP9UZjx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24007606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 20:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=feP9UZjx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9582E1F000CA;
	Sat,  2 Jan 2027 20:18:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798921115;
	bh=pocpa3FV5oJ5tq3ExC6wi62sWcaVN+8lq6NvM4CZAV4=;
	h=From:To:Cc:Subject:Date;
	b=feP9UZjxzN1V5SjTLTJqi5qlo4kNW520RlF7ENYJandJv0yuF4uInaKNB36zsSkye
	 fEr/u9mHFzk13+TY91H7laYq3drD8UKBPgh1jEspWcFzb+gt1jREkyxQM8CV1te+/C
	 oa2ht+/jpyVfH2MdbBqScNwaGpj6TtbS6YSAztCirNnuAv1BRu+9xyz4Z/3x+43sU+
	 7jEiz+XbG5OgpG9rpnZQGVwseLjmZujIYBrmB7C3B+DNnpGuUay6uACBX8yCr86fJh
	 4HIdg1SLe5aRHgKBh3WTIoISpPYxDrjGzssaVeDGi75PaGT0fyRs1Qu5peF3A19qrE
	 oy+6CHDSpUOLg==
From: Jakub Kicinski <kuba@kernel.org>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@google.com,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH net] ynl: regen policies from the current merge window
Date: Sat,  2 Jan 2027 12:18:32 -0800
Message-ID: <20270102201832.3859102-1-kuba@kernel.org>
X-Mailer: git-send-email 2.98.0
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

Commit 936040a7930a ("tools: ynl-gen: share the policy of ops that
take the same attributes") added some rather unnecessary optimizations
to the code gen when I was away. Regen non-netdev families from
the current merge window otherwise the YNL CI check will keep reporting
that YNL code is out of sync.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
---
 drivers/gpu/drm/drm_ras_nl.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/drm_ras_nl.c b/drivers/gpu/drm/drm_ras_nl.c
index be5dddc6eecb..355f2cd74f47 100644
--- a/drivers/gpu/drm/drm_ras_nl.c
+++ b/drivers/gpu/drm/drm_ras_nl.c
@@ -52,11 +52,6 @@ static const struct nla_policy drm_ras_get_retired_pages_nl_policy[DRM_RAS_A_RET
 	[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID] = { .type = NLA_U32, },
 };
 
-/* DRM_RAS_CMD_GET_RETIRED_PAGES_INFO - do */
-static const struct nla_policy drm_ras_get_retired_pages_info_nl_policy[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID + 1] = {
-	[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID] = { .type = NLA_U32, },
-};
-
 /* Ops table for drm_ras */
 static const struct genl_split_ops drm_ras_nl_ops[] = {
 	{
@@ -136,7 +131,7 @@ static const struct genl_split_ops drm_ras_nl_ops[] = {
 	{
 		.cmd		= DRM_RAS_CMD_GET_RETIRED_PAGES_INFO,
 		.doit		= drm_ras_nl_get_retired_pages_info_doit,
-		.policy		= drm_ras_get_retired_pages_info_nl_policy,
+		.policy		= drm_ras_get_retired_pages_nl_policy,
 		.maxattr	= DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
-- 
2.98.0

