Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158685;
	b=iUdaMl53IENOc9+fvKJzsDzYOHV/pfmWN/vV4Bj48cpAOW65420a86qzTqc6PV/+7/NY
	 To1WCNqNYJzilmTqD9es6LlH4PGiVILwuYkLrcfgZ5B9J7ELKo6KfP+SYpUzgv6ROx91d
	 sQ9syVCj/j6Fckv8/Tr0Y4QiBg9SP/D1LZAIoCPQfW+gAcBN2q/jYib0vslO8Bg1IL30Y
	 RBb9p1aHSMtBnC6FneM5jTowdqGJFDstNtVinjROAif3A1FbfEmgd++OD39sCAOikPbTc
	 0yOyfz31afkm35yGGgEuyodB4DD+1RcBjtL46LkujbVm1msyB0zQnZCSM4nF3EQuuJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158685;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=TmlIsp+6zxiekRWIgatsOMF0220+WqFOKzSdIjuyPIg=;
	b=YBiXqmkGC7hmSLaPS8878x2rmQ+v5NNiiQqyFC4LCriOLE9CPr7vs/D07/aQhkB3BvG5
	 oUS1vZNnpgxmRpiKfOXZVBSD68/pdI5i+hO1y+gwVb9yzv/p8nEbXWBmJr5NPvT4SmaFs
	 0In2hebNqqQtISReMY6Kosx/zilKPjjRCaMWHIcPC5aytSrFN0oCE/lU0jnSsFDgB6hIt
	 i66oH73Acci5OcxtvlCfa0BE1uf+LWmcM8eitERkQ53J1JOJSfrWFWDHL62XCgPYrF79S
	 iwGPg3PsdByOHj6QGjB8vxdKhmvpurVDHsNcAMYLoqzvs6UBJbwcJWPtvij6CCl5qOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=C8SJwDcg;
	arc=none smtp.remote-ip=209.85.222.225
Received: from mail-qk1-f225.google.com (mail-qk1-f225.google.com [209.85.222.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFA2606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 20:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FFA2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=C8SJwDcg
Received: by mail-qk1-f225.google.com with SMTP id af79cd13be357-9495c633eb5so690676685a.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 12:58:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158684; x=1796763484;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TmlIsp+6zxiekRWIgatsOMF0220+WqFOKzSdIjuyPIg=;
        b=LnnwAxd0F37QJu5aHB16KcyofQjY+qdieGqRkM6G7oOM6H+13MEvQP1sKAZH7o5kWp
         ZuBlQCuK+COy193bNCal3pzlbNnv8wwb/6RRS+Pa162Bt5E4Wg/yQek3MPrXucVCbYir
         c+4YKBUtjiY31huioCGuTPSOzk0ingKUQ20oefv2Z2CdAa/jg4XFq70pAmvdW1niUV5e
         or/EAddXI0LhocxHpQYR/0sZrVvn6N/fmhJaxE9LUM+Br/JvKSCQmh1hIeVCpQNT5ApL
         4l1UJBEZ9dDfk56SdLtpY/iFnYr41fwLV7V9g9jXOnFmeSVExjFiwnmtAa8UZs4HKz2R
         nh1Q==
X-Gm-Message-State: APuU4Z/RXeGiDkXrpXZINZLKF7Xnemx4tUz6owdgODuHUUBlXnoX9P++
	Q646vpJ28uxXOvTzMEy/YVvYmBrjozUPDyK/H9l0PDZMs2HpcyiDQTb80dpwNWwP0fGhmZmNKAS
	Iqa33S4GSQeDU9DjALzGYOZyN9/WWE5DmkysE7pblWxty4IQ3xTJ5Bkt94/dHAozIxyko4JAmf9
	tlSpskmS39ptalOLfAfv3sRXi2on0pGLe+QS5/03+L5/y3Ppzd8f4HZP4lpAnxpHNKIFYxlgXUa
	2yO7hEdR31v6q5G
X-Gm-Gg: AZFdTZeRKI/kFtS5WnEd4OLK7PB+MxHrFTKttLkklUS3F+6kJ6VPajb1ey5Y2kB+wYg
	S4iYz3ek6fV4qG8fdLGyUF5Ufqhu6NgJ4OLS9nMf0kT+VR172kF4nFJoz2bsKtkmOzhyoWXULY7
	8ttoCCPWkXXIp5+dtcEeJiyTrq8xuDLO3aI60p68OdK3ijxUi4dAxt2lx37lxdxBKS9YcwGw9pn
	kZC0A0RL0k5Cn4pmTo8v0Wo3KbhbKzC4GWbQUHLxWNeyLG/PhvxhOjn1hBa+cLdDHU63nxX3Umn
	V6+yBRql8TXQ8LGhmhKbP0+2YX8dikcJ/n38ot1WF4M9vLFWhDbsYZoPZqy0fHBzF+e/GNFUogA
	y7WSymAga0VE94lV4/dU+6WZZN+KqxoGNDIEHCxI90wOPGjvANoQfQHJrC8EhzHlt6CadJN8y7L
	5Y+tTX5+geStBhaUnuRc7JZOkgVPBAft7sKE1+WuG9
X-Received: by 2002:a05:620a:40c9:b0:949:6768:faf7 with SMTP id af79cd13be357-949bab4ee0cmr7230727385a.62.1796158684251;
        Tue, 01 Dec 2026 12:58:04 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-949bb3baaa8sm314562685a.15.2026.12.01.12.58.03
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 12:58:04 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386ad819860so8400092eec.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 12:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796158683; x=1796763483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmlIsp+6zxiekRWIgatsOMF0220+WqFOKzSdIjuyPIg=;
        b=C8SJwDcguVfxCg1D8lDtgSUVMYe+tkWV0sOxkn84DN+RLyEbrdtKKG9kErB9QrVniH
         f7r6I9iTbGKAIk4tGSaoey6DVOqYrVRLVA//F5vNS2J6F6J9fTMGGJF85l6IZvUGdGye
         FDO1jewBCDic+cdZ2lXVF/q5NRRxvhYJ5tLd0=
X-Received: by 2002:a05:7301:2022:b0:387:307c:faa2 with SMTP id 5a478bee46e88-387307cfd9emr146228eec.38.1796158682908;
        Tue, 01 Dec 2026 12:58:02 -0800 (PST)
X-Received: by 2002:a05:7301:2022:b0:387:307c:faa2 with SMTP id 5a478bee46e88-387307cfd9emr146175eec.38.1796158682104;
        Tue, 01 Dec 2026 12:58:02 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm93609806eec.25.2026.12.01.12.58.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:58:01 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	Anand Gore <anand.gore@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Jozsef Kadlecsik <kadlec@netfilter.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netfilter-devel@vger.kernel.org (open list:NETFILTER),
	coreteam@netfilter.org (open list:NETFILTER),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH netfilter-next] netfilter: nf_conntrack_sip: tear down expectations on CANCEL
Date: Tue,  1 Dec 2026 12:57:46 -0800
Message-Id: <20261201205747.478614-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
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

From: Anand Gore <anand.gore@broadcom.com>

RFC 3261 requires a CANCEL request to terminate the pending INVITE
transaction it targets the same way a BYE would for an established
dialog, including releasing any RTP/RTCP expectations created for it.
Route CANCEL through process_bye_request(), which already does this
for BYE.

Signed-off-by: Anand Gore <anand.gore@broadcom.com>
[florian: commit message, forward ported]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 net/netfilter/nf_conntrack_sip.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/netfilter/nf_conntrack_sip.c b/net/netfilter/nf_conntrack_sip.c
index b05dc8858d09..1e649bd2c0d8 100644
--- a/net/netfilter/nf_conntrack_sip.c
+++ b/net/netfilter/nf_conntrack_sip.c
@@ -1516,6 +1516,7 @@ static const struct sip_handler sip_handlers[] = {
 	SIP_HANDLER("ACK", process_sdp, NULL),
 	SIP_HANDLER("PRACK", process_sdp, process_prack_response),
 	SIP_HANDLER("BYE", process_bye_request, NULL),
+	SIP_HANDLER("CANCEL", process_bye_request, NULL),
 	SIP_HANDLER("REGISTER", process_register_request, process_register_response),
 };
 
-- 
2.34.1

