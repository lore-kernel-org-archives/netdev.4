Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487573;
	b=dnEExTDvYAY/l0+tGgFR/li4D+vCvj/qthEfD4sQoi4VdLGIwxD32ssOuUnnulhBty7J
	 YhT9P3L/rNM+Fz1SxqdI2cApsGmf7AKQyTcDdV33qQpZ+JZug+O1VVTR7V5IMbcsnKnyT
	 mmKTjHEWfCMmDSGwpzxQryCskxhwTz2RbV/CcMSET5zop+yVWFl9qEXj6mcWdaSAIdto6
	 rtz2dr6vSFzB+JGf/iGN7bt2+2gQKS0QAkHD2DLXyYwwe1A7bwbpjGeWwPXgRN0+R+PZA
	 NdKf2Yvq4/d9NzKI1fHJzSci1Cmr8KRClTrCsNIKn2w3n/UHfoWxj8lCilPWbo7CccA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487573;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=a2UE0Cxp6CSUZMH8lVrOCGasoM3fvOSdYBUEZozKPgw=;
	b=AwHF1vO/8naBsbZKj25pZwuoBujSmfju1UPzZ/gKaD2e+x7HAqYUuQyFYtbVC/xyql/r
	 mu5BMkGLuR5a/IpgLDpV11j2iOksQWwFT/67OxvL47voi6xAVdF5ieqa6mnA4bdGBhlAK
	 WkrONg5z6plsXuFWqC3TELnNy1A9NfD5B68Pc84f91qJsHrNGGNdpG0/pVWLzIM0+cqOo
	 Pu8hTf0y3Kk6Y2oITwfgvYpzGia0ZEDyfnKmeUeplUDyBxUpinNMDS/iVS+F6Mq2RRUPv
	 xAzmHEcm0wM1bIkw1cxCsEXpA6a2oaVVwqDYQQBPngp4FZrDZ/O5cQW29XBU/8MBLjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EyaKGr62;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E710E606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EyaKGr62
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1303A1F000DC;
	Mon, 28 Dec 2026 19:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798487572;
	bh=a2UE0Cxp6CSUZMH8lVrOCGasoM3fvOSdYBUEZozKPgw=;
	h=From:Subject:Date:To:Cc;
	b=EyaKGr62VrfcxuQ4rrQnkG1t+uFV6XVZ5jOosI+WqZmsn7vM7M+dgRYTkn9S+Kext
	 CvneWK4WODk5+dmtXsD/yjeWQnRVo7/eIGURkmatKOgkEIdQZmkRFsIAa6EjfcjOXn
	 fehgt/eEelF33hrPjdjIwfhbPatsbqf3GIKjcbwCWuHOe3kxEGNFx7rTMGKYFOSszM
	 YUGQEnlhfmuebeJDjUVsfsEp7zKxfKPxikUWKN788ggA5SCX2LOxkehYj8H6ABM3ke
	 nBJjsVmuWDg33dxA2k8Zvd063Mzw28TEG8TqAuu3WCeL0fvgifQ9sS1wu/SylFKsba
	 JtQtpFw+dNPuw==
From: Linus Walleij <linusw@kernel.org>
Subject: [PATCH net v2 0/2] restore APP priority selection and DSA DSCP
 mappings
Date: Mon, 28 Dec 2026 20:52:45 +0100
Message-Id: <20261228-dcb-app-mask-v2-0-77f6b3258096@kernel.org>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23NQQqDMBRF0a2EN/aXJpJoHbmP4iDGrwbbRBKRF
 nHvBccdXzj3QObkOaMRBxLvPvsY0AhVCLjZhonJD2gE1F0ZqaShwfVk15XeNi9kSt27Wmt+DCM
 KgTXx6D8X90TgDV0hMPu8xfS9Fru80n9tlyTJlUZVUtvK1dwunAK/bjFN6M7z/AGQqa5MrgAAA
 A==
X-Change-ID: 20261216-dcb-app-mask-635bc855e9df
To: Oleksij Rempel <o.rempel@pengutronix.de>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Thomas Graf <tgraf@suug.ch>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 netdev@vger.kernel.org, Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

Fix DSA deletion and rollback to select a remaining DSCP APP priority,
then restore the complete bitmap returned by dcb_ieee_getapp_mask().
Both patches target net as bug fixes.

An LLM helped with the patch series.

---
Changes in v2:
- Prepend a DSA helper fix for DSCP deletion and add/delete rollback.
- Clarify the development RTL8366RB reproduction and KSZ9893 results.
- Describe bitmap semantics for FCoE, iSCSI and ixgbe callers.
- Target net for both bug fixes.
- Link to v1: https://patch.msgid.link/20261216-dcb-app-mask-v1-1-c362715a7c8e@kernel.org

---
Linus Walleij (2):
      net: dsa: restore DSCP mappings from the remaining APP entries
      net: dcb: include all matching priorities in the APP mask

 net/dcb/dcbnl.c | 13 +++++----
 net/dsa/user.c  | 82 ++++++++++++++++++++++++++++++++++++++-------------------
 2 files changed, 63 insertions(+), 32 deletions(-)
---
base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
change-id: 20261216-dcb-app-mask-635bc855e9df

Best regards,
--  
Linus Walleij <linusw@kernel.org>

