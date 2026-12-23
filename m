Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798049731;
	b=W9mGEfhR52WyTAJdI0bLvKWmn5Av2XDbf0Hyc3ENHcW4SZYV9wBXKks9r2WIdsquwbV2
	 NOYdKsJTp+X3oJrOCkSReqTisP/FnapWrZf2HHzP4UOs9YXIpfN+h8+jBwCIEH/wpJiWz
	 biPQXB9oObPrG+xfS6vOUeCY4juss3g/cexYkfrTkzp0+E3WU6hmOptNlzuiqGBPUC8gh
	 oZzzvYd7bnM+hlGFiOKSqToeuwZVw/b3etPLiBWBD5nwe35V+VYzCtDRRXbZpv91Id0K5
	 ExL5AoDhT47AOXPiYntbymxT2Wvh/O2XLBAoLtm1UFgkuKxyPEfyS4zbYi6B6mWaV4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049731;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=78uKiXXmKoqj31iVUPbpjDRRwq3/xcZ7C0DiE9t1PUw=;
	b=Xi9bcab6QUUGcS5K9Ao6bQnuAHxrf/bJFHNmkzSqTiy+Cnm54dOCc33R23l5Pm/rF6S7
	 3Q8bNER840b6qx4lcFkjYwADWgLKj8SugzVrPDcxvvNKtCHOKpbj5tMq7EQkv80raHdcI
	 aJUPAYkPG5QVGVyYM2FE2JXVHRnvQbfGccRSSw/ZGhjlQ890ZIRnAV7Mew9MfRTy73rto
	 dFHtVdv4eOGR5KXOWQhDPpqUf/FH8heSENtSxJi+RHTDBd7AOwm8zeNuM5Yx2GL91ocj8
	 FJ1EYSzS1lya8XxLn6ax6Wlgf29DBJcr7iiMfcYTxXFCn5kXG7ZM6mr1JWZnTfhZFXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kaw0p6/b";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A718F606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 18:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaw0p6/b
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798049731;
	b=Bjg7OXD260jQeCWuZcnhFtuKAKXlGdxsyvnybFOFfPU50rcUH6JbLMcOSZqodUnadDn1
	 76XFg1qylph/d/td4/NLPW+wHdLMvUk+B/BHnWgrnqeDZ0jJ5Xn2xgpmLMfyOMhG67/x4
	 z7DQCvs7z62NG9ZyTf4h7FoqCIfxxM83k6IMVVz0oNe5Gq82G+iJZ7cm9vp32M0b4EGCl
	 4kalVjHMxbc8NHi/eTvlR/ladPfo4tKyE1LhUTYp8MIanm0XXbpdnvxaZMIJcwgEF2BaU
	 Ij3LDvMNbubAcwD4AYq14iBqB8YztH+Q/OrxgKISagPqBA4AYfzRJWSB6hg0OD7ltow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798049731;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=78uKiXXmKoqj31iVUPbpjDRRwq3/xcZ7C0DiE9t1PUw=;
	b=mJEpzjfob2Yw0pbzWNL4iwctK+N2s1MJD905v8DYfYShB2bO/tgcYXVLcIk8YmGKx+rA
	 7YVXIyO3tS2LCpzI5mUkC/J5w3HI/X1EZvA1allvj5o0yLAVUeGpjr0eYrGaFG3SOWP0P
	 z2OnQ8NqNuInBF1KxmvoSu3DNGaGMURswFSqzndVSE3ETZHT4i91Zytd9fr5VmnmyXpZE
	 67mfpolIg+LgQ3TbGQc0SUtCgVKX+LSz0O4W5t8OrdrxUr5IdqHOsbbVpDCGnMkE7by9P
	 wejN0YYVGFesjl5T/UGRN9DnpAYhD4WvfElBSBuFDo570cxHqYTcomdaO4k8Nm18nhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BCC381F000DA;
	Wed, 23 Dec 2026 18:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049731;
	bh=78uKiXXmKoqj31iVUPbpjDRRwq3/xcZ7C0DiE9t1PUw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kaw0p6/bXuCMyqM+HmiBeMoIlj5SLRGUvTyLHIDzTpaB2h18WMbXDNy8mGtUR1LVd
	 AYoYaSsdeQnmgfo2h09UBWs2brDphxOStfmTppys0MnCZQOZPc98KC/+9QQ0mBIMTE
	 EHEXM4o6b0kzA8X+UnaGb4pjVXTs3JOBnSB8+VqgW7jOh9IBhI5mOhGb0a058ew7uG
	 ns0MQHLVU2cVNDCxlOuWVlnu4eYWfVyUKDTsyDvRE0oc0JieiFqL2yibrXCT4ZCION
	 vnR2QTjkb2iz8+FQ+J9rgUV9rEw9tXPDOFGCXM3BqjzxGrROei7vTxZw7ESdzdDRfw
	 zoJxyaV0fw59Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4AB09570BB;
	Wed, 23 Dec 2026 18:15:30 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 23 Dec 2026 12:15:30 -0600
Subject: [PATCH net] net: hns3: fix double free of skb when padding a
 tunnel frame fails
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
Message-Id: <20261223-kbug-l3936-v1-1-93254c5ca4e1@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAMEPLGsC/yWMwQqDMBAFf0XeuYF1IwH7K6UHoxvdtqQlURHEf
 zdtjzMwsyNLUsm4VjuSrJr1HQvUlwr91MVRjA6FwcSuZrbm6ZfRvGxrnfHUUOBAzneEEnySBN1
 +sxuizLj/ZV78Q/r5u8FxnBp60D9zAAAA
X-Change-ID: 20261223-kbug-l3936-b040f2f06ba0
To: Jian Shen <shenjian15@huawei.com>, Jijie Shao <shaojijie@huawei.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 netdev@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798049730; l=1649;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=EUUfACFDq5QMM0lBfmfxOAvXHP46DwLGH3SquS8/qGk=;
 b=PA0GhJh5oWCXYTqKTkO8V/Qca7fDlTvk8n/I1ZoTULMHGEcUEAO2Oj1HyHe6lJWOs0SYsJaRH
 QbpVY/W9pG5ApzA1x0sTXAWLUL/3L4ulwmWzXsSTKu2mI2DD/CaBOsZ
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

hns3_set_l4_csum_length() pads short frames with skb_put_padto(), which
frees the skb on failure. The error is returned up to
hns3_nic_net_xmit(), which frees the skb again. Use __skb_put_padto()
with free_on_error set to false.

Found by a static analysis tool.

Fixes: d18e81183b1c ("net: hns3: pad the short tunnel frame before sending to hardware")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/ethernet/hisilicon/hns3/hns3_enet.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/ethernet/hisilicon/hns3/hns3_enet.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/hisilicon/hns3/hns3_enet.c b/drivers/net/ethernet/hisilicon/hns3/hns3_enet.c
index d9583fa0d102..74711a922e3b 100644
--- a/drivers/net/ethernet/hisilicon/hns3/hns3_enet.c
+++ b/drivers/net/ethernet/hisilicon/hns3/hns3_enet.c
@@ -1430,7 +1430,8 @@ static int hns3_set_l4_csum_length(struct sk_buff *skb, union l4_hdr_info l4,
 		break;
 	case IPPROTO_UDP:
 		if (hns3_tunnel_csum_bug(skb)) {
-			int ret = skb_put_padto(skb, HNS3_MIN_TUN_PKT_LEN);
+			int ret = __skb_put_padto(skb, HNS3_MIN_TUN_PKT_LEN,
+						  false);
 
 			return ret ? ret : skb_checksum_help(skb);
 		}

---
base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
change-id: 20261223-kbug-l3936-b040f2f06ba0

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


