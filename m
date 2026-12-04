Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369716;
	b=zvSG86TiJBGeT/sziAyU7uMt7aS834RFWGbNcgj8yu0CyIGKMsfj+odbWb/UXWVj7b4a
	 7OmHwEiFl+YFiY0WQoZe2/H9892aqgCQU8Pt+MfPhGIVlYHBnH6u+QF7CFLEA8Sef5HAM
	 reHIg8oXAprhHj3k10blZVhvM6Lv6ipjZyBXPSwcPYPH7oHEnDRFvc0/rKkc5ZSQzGhH9
	 33MhRxsNq/djtNbK7RHr6+NzN01pl/Ck5ZJIf2B9ENDYzaof5OADsQt66nKzZ9PudW+o9
	 3/bZtndCagqO2Xpiq8zS77E78m8NOSae1+gHTS+1OhtVvSucTdk4mEdhKNsXrOh93lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KIY8+5FJ/PdZv+4GxU59PRAlseY0f0gzmCpXe96kzl0=;
	b=sGl9vu6n/lYJQEBNHdfxEnkQTUCHlPFC83UQVYtj/WAZMJids0ET0Teii+nt+rV9Ig65
	 o05u7SXxBzdmLSrS+INEZ63iRNwVSBESZ+3gy6FO1hP30Q4s6g9FuymgYM/ZtTZi8CPS1
	 6fk3TkUXPO0ONMP79YM1CXCF63gO2g7SJCpnHxnVdU+cEQTLCGCRF27cTKWlLqlRXyJB9
	 jO+BWuqgcN/74BkbHMCdymqC9Uv0JBZMyFsChrnVTZL/IAasYI8u4Loj7Oyj0NZfTL0CN
	 P5OECoAkxGRcVvdc4Wlu20UaGDA82Vg88IgbZ3cVExWNzpMn/VoklnLMBVh4wOwQpVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=SxWQGywx;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CC3606A32D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 07:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29CC3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=SxWQGywx
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b413997581so462403a91.2
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 23:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796369715; x=1796974515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KIY8+5FJ/PdZv+4GxU59PRAlseY0f0gzmCpXe96kzl0=;
        b=SxWQGywxJS6mk248XIcN5tD/QAQP/ATfHshptpk8DXmApKhWtdl1qZNFdXAzcavbPT
         gX9cIZbj9bZRmJATABw4jZLWBzuXFXPcrHnSg+lZJvG+CqAU+i+pwlnbKQiCjeDN1hc2
         WpiizLBBbbIQIZO6YavRdnazzEMSSsDglW/Tt3xAclPU6mjyvkgWWsCcVB9NjwGuvJyH
         ilhtS4uDDirdwe1ZuvCGRxtRAO7fTMvzk/exoWGLin1JZk7Q7do+z3bbSsAiRZqYbYvK
         cz3X7N9QOpfIms8Zh02aAk+O/3ybSHn6/eODCYJ9Epb+jbC9YREtXL9UHV6PrgLknPPs
         6orQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369715; x=1796974515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KIY8+5FJ/PdZv+4GxU59PRAlseY0f0gzmCpXe96kzl0=;
        b=TlBeBu+YbhrjaZ2SaGFhrVHKF/ZqLMqoRAueqPb/9HHCfllbFIn9YgOPvkYf8Y/PXR
         aZ+ZZToBsazzUPi53sqEnRsrZcdYSDmghBeC18QFKdI98iDlaq1qmoxPW/ggn/vIA1wi
         H85ogiPRXMeoL1xRoUGIJ8NNsaOprUds3ZYAcpIPpVhRHjtUpLOoSxaeZur+zAEzq0Hv
         kg1kYSIdi8Ru354yxQ6MW29dqjvoIElxcqNT+cCSZ093+hvtDRn1N1PTkCVtHrWJgyNR
         eAJoBqVOLzBG16wwRwV+ifSxn6Vtv3Utwt3kG5fuVaGhv6a1vDssR2U/ZB0Z+dMPIibT
         pgWg==
X-Forwarded-Encrypted: i=1; AL+hErHLF9abaHBUFmNNulYnEF2SVaKPEMd2vzKCXEBi3RhlsKJMCLjPM9C0Ut3TCkeAtbzdXF5zi58=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cXze9JSgZ/uTliuNLmlLRdUd4DP3TGJWPEBKo5WZYf9YH25gh
	bELWU/TP4xCP1Cs03diQAp/eSZR7EGtosB+GmbSx/Hmx7zQ61+oG4ozhPPu/m/6lSOZSl9oVgdf
	1ZVFsFxRFodTEXrn26oZUIQouVAp512pwhCkPOoM2/CBWldVQBgYy
X-Gm-Gg: AZFdTZdUMFomz3phh4LirpQ2Y+3f8eLiW6E05v4Imt7qpclvxjc88t2r/RDtu53MXlw
	gXzRMwaZOqKgFdUZh3HgrbmfWqDTwBAmDefKao1Q/AcMHQ+kdQIKaPsa3Tihb6RsIOpMvH14qYf
	MKdYaC61XpxZL7nV2gxcIOFtGs0+hgV8gxyHod88xEtZ8RYCqq32GsvitYhGxTGkZ8limJ32pwW
	vUxKBZtfeMW24+k5TNoG6JtDQj7CqOvHZWf0fs9O2mzsE5ZdhFhCDlt5fXfHCJcXqz0ycDudLII
	CSl19r7WLwtaK1Q5LZ45ctKPNQ3RwL8qkXzZWSIrge+9EHJCDQ4RUEDqa4H+npni3d2jMjzvrvr
	lT4N7hXJPO+7dYxBvfPQSvs7ArPg2bVoND265atO9Vi4wIw==
X-Received: by 2002:a17:90b:3909:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b5e063ee26mr922476a91.24.1796369715421;
        Thu, 03 Dec 2026 23:35:15 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7bb9b71sm3381928a91.5.2026.12.03.23.35.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 23:35:15 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: David Ahern <dsahern@kernel.org>
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	netdev@vger.kernel.org
Subject: [PATCH iproute2-next v2 4/9] ip: fix the encaplimit check
Date: Thu,  3 Dec 2026 23:35:10 -0800
Message-ID: <8eda82be-8115-492f-840a-007cf523c0d9@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <3c88d843-f74b-4982-88c6-2bcf648348e6@mid.andrii.net>
References: <3c88d843-f74b-4982-88c6-2bcf648348e6@mid.andrii.net>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

get_u8() returns -1 on failure, so the "< -1" test never fires and
"encaplimit 300" stores an uninitialised byte.

Test for any error.

Fixes: 288384f22ffa ("TUNNEL: IPv6-over-IPv6 tunnel support.")
Fixes: 9d0efc10487b ("ip: add support of 'ip link type ip6tnl'")
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
encaplimit 300: was an uninitialised byte, now invalid ELIM.

 ip/ip6tunnel.c   | 2 +-
 ip/link_ip6tnl.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/ip/ip6tunnel.c b/ip/ip6tunnel.c
index 347bd46a..68517b40 100644
--- a/ip/ip6tunnel.c
+++ b/ip/ip6tunnel.c
@@ -181,7 +181,7 @@ static int parse_args(int argc, char **argv, int cmd, struct ip6_tnl_parm2 *p)
 			} else {
 				__u8 uval;
 
-				if (get_u8(&uval, *argv, 0) < -1)
+				if (get_u8(&uval, *argv, 0))
 					invarg("invalid ELIM", *argv);
 				p->encap_limit = uval;
 				p->flags &= ~IP6_TNL_F_IGN_ENCAP_LIMIT;
diff --git a/ip/link_ip6tnl.c b/ip/link_ip6tnl.c
index c2a05cee..1809c8c1 100644
--- a/ip/link_ip6tnl.c
+++ b/ip/link_ip6tnl.c
@@ -195,7 +195,7 @@ static int ip6tunnel_parse_opt(struct link_util *lu, int argc, char **argv,
 			} else {
 				__u8 uval;
 
-				if (get_u8(&uval, *argv, 0) < -1)
+				if (get_u8(&uval, *argv, 0))
 					invarg("invalid ELIM", *argv);
 				encap_limit = uval;
 				flags &= ~IP6_TNL_F_IGN_ENCAP_LIMIT;
base-commit: 06b62d179bbb5b62cba965dcda48a613dbc59416
-- 
2.53.0

