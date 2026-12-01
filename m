Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107102;
	b=vOGs8VhYTbZSahuyO3GKidrqDb0NOg9B2WqHcDrhnoptvsbHCe1xCvAYM22t5ia//2vC
	 n4+bvVuuuHtAvbS+Ly5mQF+JuOL8r/gt+8Jbgu4T7K65pwKhdGWcj38AM9iATrENpgDZr
	 xeoiC5NIFy/64QUZegoqmhWo4Sq3o0C6aqmKQDjBkjbU5IcJKffQexSjAMCC0SXze91OY
	 qwDbblOhFosdDw8IXkL6H95Rh/0vE8HkXOnearIxuvX9I8SumunnnMZz85TRT3eTqwLFQ
	 rTKU6ci1ru7UcODgtyAY+U3OTmlfV1q9SjTCmOtVmwmtvkMSI1DtUWLRQUq041CXyig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I7K8vyFmWNVG5YDBswcgJVTPC6q7BQGm0Agcg5JocH0=;
	b=MFYrZKLW6QmaPWSLADO7AN03J6q1ZfWM+rNTSnGgIkOAz/NKPyNWFnqUyBMjEIIcljN+
	 ObwUx8FOddHqXCWgyVoXH+RoB/ObkxT+Jc8h+LxO/2rV2FKjxg5orkspyQfEz3kXVGhMv
	 P+3YjI5YeJHce5zK0AgT6hx/CXYwpuxdgBF4eV6Z+/yH06k2VafnNcCtaivB4blIE2Y20
	 RIQwCERYbY8EBQVcfOKhWSpYvSUllHiy0iX1Drnjdw4/KFrmcCrIrDV2iuPIy9Sx5FPYS
	 Hrk6oZm4zIa8W8WcgqCQBdIsCtQFKO9pjx4MXjFkPl1op6NMNzQCPGZoh1ZkEW/Mqag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=iDsgC33J;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A39C606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 06:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A39C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=iDsgC33J
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0481b35c9so66118665ad.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 22:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1796107102; x=1796711902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I7K8vyFmWNVG5YDBswcgJVTPC6q7BQGm0Agcg5JocH0=;
        b=iDsgC33Jszsc150A5c9jgMaiAVgWyF9eQmRMQZjZaMrzyR1snfk4+3+BWncCF21xzy
         4RpfmRTGXHwcqO2nNi/fIcQk4wI9GxWmfmBE/H5/5EltNh9HrR+SXuDUqiuI3Sz5RFAO
         JFEanhyd3WyznluTVLQCkp1omV/Svlbcdhcr3M6UNI0CO0sIWUjvdbs3Yyak3zUwhurL
         S3KhGJ9YDHpJDjnOU/KtQAhr9WUufTIlpT6gL7PunWcmygEKCTL+mdNITjs+Ar7cbz4I
         LupKc+be7fke2R0RZbJx738oEt6/UqeJT/Bno3DY5MOm6l6twVWhk1Yv8JSvnfr6rAYQ
         3SGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107102; x=1796711902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I7K8vyFmWNVG5YDBswcgJVTPC6q7BQGm0Agcg5JocH0=;
        b=kl0Jym+ehf15JUr1RthCS9rufdi+zkNmoMTBFl2SJoq8WwmUbySYUBY8x3n1xWb/6f
         25pt8psCb3YcE8G3WE7DEut0Ty6OLkb8T6u+od4CuEq/HAvMJncNdXTmm7Yhxzm63DnE
         puWbnsol4jrPueIQ8WOhdRyYaX/fBdM0Fng5ONu+Xfa9T/HQuOLZvKruWNvZkeFPZCg8
         ThgRPUMS4X79Baeu3VlWSI39nrncAhX28fF6PLxAJbacvLeaQcHgzlR29ot/uZO4cosE
         fruZ8mFFNbqPvO3fjlclWw46v1lCRRfvFnzHPFVq+0yqeBZ5NBenUPRGZjEbUs6GviJF
         oueQ==
X-Gm-Message-State: APuU4Z/eJcbMWSAazoZA4LQCGsJBGBfFtJHgklWpEdiFXjOkV6MZgZ0W
	622Xk3x+UxavfbIU48yjhgTD107HCD9HAWQobgZ2KzqFdhSPaBxGXEVshDuDjR5WoXtMbUZd6J8
	lDXLaFQ==
X-Gm-Gg: AZFdTZfnbJ1qt3ofQZJP3bpNiIwhzErUMWdclI842gXJmJYQRxZV34hGY8HwHiCemmq
	0z7mNV4tsDdWONHerddsClSm6C7KF+RiRtDQ6RdtJuKRgzJXRdmY91G4yWSHIMgID1dYq7KB5Pz
	FxgA/4TVrGrtov8Dp6Bd9nPnmIja2FNi56knDvZdXZRlJdDFdqKVXbpbRWdg99/UkxhowcmpQtY
	Epn/EpdBLaYgMfhw8PHGUpb4IBOjqfOPDagLsiNkr99woqhMPafQGt59Mg6baLnWvc6I3Qn0NOR
	dJ6tjV0+lsbWro77TkAQeaNAzCuMz3VglUfGdq1IVLVGX8qRFCDFQ8iYP7gRlXal83Daz6GtK6F
	eb2d1YWG1wmVvVO7MjOTD6i7iaPtHDb/Ij92SeVTCivaPDmFIBKJxWA7JoUWC2L9L6HXI4AWlOw
	YD/mXpRBld/UQLNdJf+1QeKG+kQuUuvW4O1099ojdcyEFbd4E1VRqCXFfqnCj9I2jtKMKZGlgbV
	iJWLJm4RmC9uYutU42r+SnpvM7e25INP8EH9lPEjRES5wB1azDripdz3Af2WDd4z4GkKYqZY5xQ
	1qioE9R19mwY1tzoIKo1cs6ODjhZLc5+Vh3LCLaSaP/JJQMZIJbGMRQazj1V8vBzILwAtTZ6vNj
	FpTFUJyS8BjVpduR57xWs
X-Received: by 2002:a17:902:ea0c:b0:2f0:3123:899c with SMTP id d9443c01a7336-2f03f0c1f37mr356865765ad.5.1796107101770;
        Mon, 30 Nov 2026 22:38:21 -0800 (PST)
Received: from 24c857d0c3be.. ([122.51.212.64])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08164dacbsm146250455ad.68.2026.11.30.22.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:38:21 -0800 (PST)
From: Zihan Xi <zihanx@nebusec.ai>
To: netdev@vger.kernel.org,
	linux-doc@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	rjethwani@purestorage.com,
	zirajs7@gmail.com,
	leitao@debian.org,
	brauner@kernel.org,
	jiayuan.chen@shopee.com,
	runyu.xiao@seu.edu.cn,
	tom@herbertland.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	vega@nebusec.ai,
	zihanx@nebusec.ai
Subject: [PATCH net v2 2/2] net: kcm: document transmit memory budget
Date: Tue,  1 Dec 2026 06:38:01 +0000
Message-ID: <45ffb33a96ca45bcef39985177e420a206e0a4cd.1796043121.git.zihanx@nebusec.ai>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796043121.git.zihanx@nebusec.ai>
References: <cover.1796043121.git.zihanx@nebusec.ai>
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

Document KCM's per-message SO_SNDBUF budget, including retained page and
skb memory, EMSGSIZE behavior, and the limit captured when message
construction starts.

Signed-off-by: Zihan Xi <zihanx@nebusec.ai>
---
 Documentation/networking/kcm.rst | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/networking/kcm.rst b/Documentation/networking/kcm.rst
index 07778f29211c..e64fd3c35773 100644
--- a/Documentation/networking/kcm.rst
+++ b/Documentation/networking/kcm.rst
@@ -102,6 +102,14 @@ greater than this limit a corresponding error (EMSGSIZE) is posted on the TCP
 socket. The BPF program may also enforce a maximum messages size and report an
 error when it is exceeded.
 
+On transmit, the KCM socket's SO_SNDBUF also limits the memory used to build
+and queue a message. This budget includes the message data, skb metadata and
+the backing pages retained by page fragments, so the maximum payload can be
+smaller than SO_SNDBUF. A send that would exceed the per-socket budget fails
+with EMSGSIZE. The limit for a message is taken when message construction
+starts; changing SO_SNDBUF does not enlarge an already started message. Set
+SO_SNDBUF before sending messages that require a larger budget.
+
 A timeout may be set for assembling messages on a receive socket. The timeout
 value is taken from the receive timeout of the attached TCP socket (this is set
 by SO_RCVTIMEO). If the timer expires before assembly is complete an error
-- 
2.43.0

