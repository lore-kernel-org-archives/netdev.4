Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530195;
	b=D3vn+rAkivhMFGekhv5eylv59KCYbFE3uaCyUVIm7B7beVwY1ODzgH2QatYyVl+LNJmT
	 BZVLceVvsVGrQNvXVeAK4jaAviHA7r5bIIuAyu7JdGMvok//6Nwnb3hFoKi2pTu1q28dn
	 UqeaDJr5rJNOHj8WQGJCCVfTnECF9qSU0ER0N3DrYLjEwAsMQngWmp9/Y3GWqUsywVOuO
	 tZnvvTMRABRygrZFUOaOg1YC6hv1Q8t7GivSP7N7oBa/jdnnRSycRAXKysR5m7+IBKMSo
	 xIVdHa/Lq6gndisx8Z3/MWKu4n5jPwtfXirzHOTnBTZOnpGkja3IZd9t8NxGVDUv09A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530195;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=pJESZO2qKOYfVMurEqhASK8wo3Hd6LAAXfuI0rbsUfo=;
	b=AFCsRw9h01WlqfZLT8uH211w0S1IeMCyRJuRxBfAbpznXzPDn3KhsG4QTHX2IaypgWIm
	 nXJ8FKRyoe1xbkqo+DeNXHtschTq3vnT3NY2zAvM+4isssU7mdgWUHb35Zwz4f+YB0uGL
	 4cOQIMjEGxVz0Lxt3r49IVr0X28UkUxf/0YW/AWSqebaxjruBkFVyVqUt+srAbQ2xjpxT
	 DfdVWdaSI3tWJlglUQgOzs40tXVYc9ZGYHOHDv2y8cFlClxuZN2typfDlPzO/qYRlYhAd
	 a2cDdv9kB0nrRCxIEvakEffwzZ0GYWqYPRq69RJksqb8pzpQK6UpUIAoH6uSGvun0TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=W0vGf3w4;
	arc=none smtp.remote-ip=209.85.128.228
Received: from mail-yw1-f228.google.com (mail-yw1-f228.google.com [209.85.128.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8291C606A332
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8291C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=W0vGf3w4
Received: by mail-yw1-f228.google.com with SMTP id 00721157ae682-8b4d86f5328so8228187b3.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:56:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530194; x=1798134994;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pJESZO2qKOYfVMurEqhASK8wo3Hd6LAAXfuI0rbsUfo=;
        b=0NX9ieKv0Pc1qFvKqedq4WLPLpiKPxbixwy862R1LD1k2AFjLN59lL0YnQIqpbHBEF
         /HDXHAo7Ham55L49/ekTysSzMif070bWIxqwqYg5HCf80hy24bYFvL4MG8NpW5QQMC43
         X34IVcTwMGQCu56xwQvMjSCvPPu1eRUzH8wwZBtRBjRPmQBe8upZjkSpMfPgJ41DAs9U
         SpylkCIYUvZzPhD2cQLTh2/b17FZoY1a/kWQcXreegMt7iZbSWGbC6y/BOWRvgOamqBd
         AJn2WHxFA11tsA+6p1WL22dtKZD+eLvPNemPKc8EFN1eQcYecgF+eonWbnClnlzD2/L0
         tTHw==
X-Gm-Message-State: AB4q+uE3F7FAf9g3le195kV34DAWUkpZeh+rX7TXk1LsteoZYzC+1m7y
	g003oEhHf3q3J/Ap+IdMmp3tF2t39ReQxh11mF46Sk3MBl2x9yVJef2fI3jRp2kEhzOFADV9HDw
	UMYJwkoF7bQOWYS7qNf+9dt2pWYwrkibU/HO1RAkQc6ZBlBn/9hOC/IjqkBVNLmCsimko8DcehU
	nrCFnVaaPygzK/o6tUCuWvdbm+VYeN5w965JTotM4+JqZUoDMGHlRx7kQ6RUuRbF/WKYakLgEOb
	fL6+dybwIvEdU8p
X-Gm-Gg: AZFdTZfi/RtnXmYm/H2L4rGP4sJcX22di4UmUXBtrJweaY30XSDGIS6MKyKThT8bxkJ
	aw3r0IrLcitWN2qAsH7A+2BuyreHWDEc1E6rpANSHISqbcWjmxLoLL2L9XIDgKcNUax+VJTZgU6
	MaQkmrqsIye1BfymJ5LsQIPPFWDkb8G4fkEyl6qIVPST+cU8kAFANKmoXL68hVs4zrHKvd2ly9p
	nPJeO6PEqGstzrxL91nXWRVUoCUz4DHichDnK6ADPmnTYPJ+9Fu4qf3F+7M/6Kg/qZio83l7ldA
	hq8HAGPkqKqpEUQ2HJymFhAKvhAwZeuMvDumP8L8aXnqvqJgeUV40ZJLTu7JRVCSDdvlAJlTlcA
	+MFJSw9B9tqmc/kRi3bGMZK7XCZQu/RLnTdViqCuKidqlKfNPEm1pCfbYrzEQIw+KzJiLgkghJ8
	ThQ1g/9hHvvw2K5xRQldIH0dmrpHIKv1mEr/3/LefXjJ67rTDIIEM=
X-Received: by 2002:a05:690c:a199:b0:8b0:cc24:f7b8 with SMTP id 00721157ae682-8b7d8a4fd88mr9097357b3.69.1797530194232;
        Thu, 17 Dec 2026 09:56:34 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b7d769a420sm597287b3.58.2026.12.17.09.56.34
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:56:34 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94960131b4eso203425685a.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797530193; x=1798134993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJESZO2qKOYfVMurEqhASK8wo3Hd6LAAXfuI0rbsUfo=;
        b=W0vGf3w4QMb8+vDswVnpNY9fUa6TXtoH+BMxMUI0QJoyHXA5RzAnRg9ZEXpFtqD2BM
         v1DYa7oxHPK2vsXG2lJ8GiJdPsS8G01I/j5GG4CAx46/hT+1QaP1nLg16zdgRyhAGM8J
         s+MWdpkgMrMHSoyq3jPDIDAAGaWMcYi/jqrMA=
X-Received: by 2002:a05:620a:400f:b0:93f:3120:6c6d with SMTP id af79cd13be357-94f120f335amr482450985a.35.1797530193558;
        Thu, 17 Dec 2026 09:56:33 -0800 (PST)
X-Received: by 2002:a05:620a:400f:b0:93f:3120:6c6d with SMTP id af79cd13be357-94f120f335amr482448085a.35.1797530193112;
        Thu, 17 Dec 2026 09:56:33 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df62fdbsm469356385a.8.2026.12.17.09.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:56:32 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netfilter-devel@vger.kernel.org
Cc: netdev@vger.kernel.org,
	anand.gore@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org (open list:NETFILTER)
Subject: [PATCH nf-next v2] netfilter: nf_conntrack_sip: flush expectations on matching CANCEL
Date: Thu, 17 Dec 2026 09:56:27 -0800
Message-ID: <20261217175628.2403128-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

A CANCEL for a pending INVITE normally results in a 487 response, which
process_invite_response() uses to flush the media expectations when
CSeq matches invite_cseq. If that 487 does not traverse the conntrack,
the expectations created from the INVITE's SDP stay until they time out.

Handle CANCEL requests and flush the media expectations only when the
CANCEL CSeq number equals ct_sip_info->invite_cseq (RFC 3261 section
9.1), as the response handlers do. A CANCEL that does not match, such as
one for another transaction on a shared conntrack, leaves expectations
untouched. Note that flush_expectations() removes all media expectations
on the master conntrack, not only those of the cancelled INVITE.

Since CANCEL now has a handler, process_sip_request() parses its CSeq
header, and a CANCEL with a missing or non-numeric CSeq is dropped like
the other handled methods.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v2:
- Add process_cancel_request() with an invite_cseq check instead of
  reusing process_bye_request()
- Rewrite the commit message

v1: https://lore.kernel.org/all/2b91c026-1fdc-4ded-b2c2-eb2a6dc39956@broadcom.com/

 net/netfilter/nf_conntrack_sip.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/net/netfilter/nf_conntrack_sip.c b/net/netfilter/nf_conntrack_sip.c
index b05dc8858d09..0f0cf4895a69 100644
--- a/net/netfilter/nf_conntrack_sip.c
+++ b/net/netfilter/nf_conntrack_sip.c
@@ -1316,6 +1316,21 @@ static int process_bye_request(struct sk_buff *skb, unsigned int protoff,
 	return NF_ACCEPT;
 }
 
+static int process_cancel_request(struct sk_buff *skb, unsigned int protoff,
+				  unsigned int dataoff,
+				  const char **dptr, unsigned int *datalen,
+				  unsigned int cseq)
+{
+	enum ip_conntrack_info ctinfo;
+	struct nf_conn *ct = nf_ct_get(skb, &ctinfo);
+	struct nf_ct_sip_master *ct_sip_info = nfct_help_data(ct);
+
+	/* RFC 3261 9.1: the CANCEL CSeq number matches the cancelled request */
+	if (ct_sip_info->invite_cseq == cseq)
+		flush_expectations(ct, true);
+	return NF_ACCEPT;
+}
+
 /* Parse a REGISTER request and create a permanent expectation for incoming
  * signalling connections. The expectation is marked inactive and is activated
  * when receiving a response indicating success from the registrar.
@@ -1516,6 +1531,7 @@ static const struct sip_handler sip_handlers[] = {
 	SIP_HANDLER("ACK", process_sdp, NULL),
 	SIP_HANDLER("PRACK", process_sdp, process_prack_response),
 	SIP_HANDLER("BYE", process_bye_request, NULL),
+	SIP_HANDLER("CANCEL", process_cancel_request, NULL),
 	SIP_HANDLER("REGISTER", process_register_request, process_register_response),
 };
 
-- 
2.56.1

