Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065876;
	b=Ob9chLPUExaffq7w68ZSp3ulB0qbtsxyZlD3CR7yvXhmbj7QFoDi2vTWr5JDbv0PmqAA
	 WIOTyMCuW3OLkPKPJ2m6IcliGBgKbPdGtffwHjCDj9kRODeSszswZIvm7oqRq9z5AF6Tp
	 H29ZmECg8TLthBD/zYEscIgovbhEBlkq6QhDQtQsW0Dr/x8UgXcmLc7QX7U4jUefHtyOh
	 olZMicknW81U+Zj3p2/fGoXAQdZ1hk34QafWo2QCpD1gF9CJvOwVE0dsI4p/2j9Tt2+Iq
	 AvDUqm6dQTHLjsqxteQOzTUdS4C/nSOvx5r0hkSmskEBTQoO2hqawjaPsrKxIt4gp0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xey4kdSC9dxVdGogb3hNt76wST52TNSRj6v/dsa+1TE=;
	b=vjTeatfhmbk1V70GtJ9nrfhI9a3mF58sHnK4UQTBhfdk9nvAVrI5l4lfgOk5gcpD1dPT
	 vpN9U1U8M84F/aOy3U/pa4krq22erWcKkUvUMuVW9QqADWTksJft9hXRCgJk4Tarqvs/U
	 NMhWYpEN9pDR2NrdSGKcrujnxc8peLtvZVEHTH4ZOVl4UuiNCjd9j7kzx1EDpVTMoL8uv
	 m3HnzxZudHKNNWa4f6bljXMtEGztbLB8orVWl7WyVIIy6KfL7S0p1BpnydkvAdWLyUHRJ
	 2ZfOvXQoSZIoatclsavPGfUwB9H9KCmU7OtuovEv2MLQQPFuh+OMtLdwvsScvxjX8rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LKGL54se;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CD1606A335
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45CD1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LKGL54se
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so965537a91.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796065875; x=1796670675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xey4kdSC9dxVdGogb3hNt76wST52TNSRj6v/dsa+1TE=;
        b=LKGL54se6HL2pv7Zwcop4n/LXU8j03ebZclvWXpPWLR2T41AGVzsO7wmVFjVIqkeDB
         YrXsrYcYA+Pl37AOllbPbpKua9gzAoOIFzODUdKEmZlQHlLzM7F/z1zrtjwD2BsgO0iT
         mW/Q+1HNd0TGcL4bcvL+Z0C7nT7mVin3mQ0cQ1CR42BRJD6PfXMc2o5uofhRN9CIXO6f
         rhZ7aT/UsAnHcf3IpgsaXl/SbtL4nwvv5XHWb0ahJZQcMzeUGmyCO51OfaN13YA/je0J
         kQHsWgTtFlGOEm3RPu5eJBsNETqQUTwhuqQ5lkqerkEj+bpBHYHv6fLzaP3s65my14ht
         fHeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065875; x=1796670675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xey4kdSC9dxVdGogb3hNt76wST52TNSRj6v/dsa+1TE=;
        b=jcfzErC3M01EMCB5VGc4Ct2LGQC3hmPGMcZlho9nd32qxG6HGOoToQmAS5Ozzrke29
         CR0iZ8aRQiDtLbzVuw7FbEt4DebpyYK4Z9JTSGj2gt9NR0J6GP+Bdp3jzEv/qhJj/Scb
         K8HnHSTH9V7yLUbPuQj6x3Ucgj6L5am7uUAlxgHsdSryqvN+UHDJQi2C6HkxjzGctPo5
         ZN13XCHj3fEw7RMixsV2flMWlzoGfWjsWke91hS9glWvZdwqB1BxjwcEBcbkUG4KDCvu
         +h+L+yoNEUceY5O6bSDIedHgCVnX/iT6ODgetbbxw/o4tFGlZxgl0yphOcdsRhKgea+S
         VEsw==
X-Gm-Message-State: APuU4Z9xkvi8Py3/vvgi2byFYJ/GYG2sKrDb2/6ZryWkC86Oladb/3Xo
	Jey3kRmQ/37L0+/ygmB22nhym1zWzzbJiWNK5QHd+daTtV8IRQB5SW0vfdB56ypldI+GV2AtLto
	B4aBo
X-Gm-Gg: AZFdTZfDSzEnbKzNqdaal4kOF30t3Z0SDP5ZjXJsQb78k482lrcqDRpsVns2uUqPnYf
	ON/EtG26nRROWcwB3NWRdjDgBcw5FSLkgYc/cF0nuSLVKGMeGz44i5ifzTQLEWMhCuy9Erwx04+
	bshBoEOOK+2ndpWL6wPXabOq2BaF5ITEHqa6IL6ajXAQD0nGKuI4LDfv7inOw+cO24jQDgMmxMG
	dRipAav6zymIhaUeMtD5pXy93jRicSJMOb3GDYTa4uOVmYAo16VLTFMEod8S0bUv+G+6Ite28J/
	K0EcCyFOrQ6q5s8HHylpX7xFvg/xpbLU4Vj5HeVxt0n7b67Fcui19eloHnvp54DtTXUdeaI/J7J
	KYkrMD/yLTY/xbb6h/oxqZhJXRIE8HAf4dIRbvzVA4sxSulZapAVhm/fsLfiDKpPFJW4CIP8CrQ
	cH7aDSCFQcgK52ZkG25x10gPoDHPfTvcPDTvLagZi2Noy8IH1Ueh6OSsjTMonFe4/gD19haiPMI
	ZrCkTwSLi68ZG9Z3C2zAR/PeMU4RSEq4ijcQxIUmW86+Ebwy32e7Qqfp7KMJFCaTi9XWEk+U9k+
	qlvYcajlUomOmOULYjFLz9nJ+uN5WA5Nac5Sae6npO4KrW0QXiWB4vsOLkS8BalGgDEI
X-Received: by 2002:a17:90b:4a90:b0:3ab:e588:c295 with SMTP id 98e67ed59e1d1-3b41c95b542mr22119790a91.42.1796065875509;
        Mon, 30 Nov 2026 11:11:15 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm55591195a91.3.2026.11.30.11.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:11:14 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 02/10] ip address: rename the shadowed parameter of ipaddr_reset_filter()
Date: Mon, 30 Nov 2026 10:47:03 -0800
Message-ID: <20261130184752.545119-3-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130184752.545119-1-stephen@networkplumber.org>
References: <20261130184752.545119-1-stephen@networkplumber.org>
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

The first parameter is named oneline, shadowing the global of the same
name declared in utils.h.  Rename it to on.

No functional change; the body already assigned the parameter.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/ip_common.h | 2 +-
 ip/ipaddress.c | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/ip/ip_common.h b/ip/ip_common.h
index 3f55ea33..52b998cf 100644
--- a/ip/ip_common.h
+++ b/ip/ip_common.h
@@ -46,7 +46,7 @@ void iplink_types_usage(void);
 
 void iproute_reset_filter(int ifindex);
 void ipmroute_reset_filter(int ifindex);
-void ipaddr_reset_filter(int oneline, int ifindex);
+void ipaddr_reset_filter(int on, int ifindex);
 void ipneigh_reset_filter(int ifindex);
 void ipnetconf_reset_filter(int ifindex);
 
diff --git a/ip/ipaddress.c b/ip/ipaddress.c
index fb9c05ee..976fe83c 100644
--- a/ip/ipaddress.c
+++ b/ip/ipaddress.c
@@ -2447,10 +2447,10 @@ int ipaddr_list_link(int argc, char **argv)
 	return ipaddr_list_flush_or_save(argc, argv, IPADD_LIST);
 }
 
-void ipaddr_reset_filter(int oneline, int ifindex)
+void ipaddr_reset_filter(int on, int ifindex)
 {
 	memset(&filter, 0, sizeof(filter));
-	filter.oneline = oneline;
+	filter.oneline = on;
 	filter.ifindex = ifindex;
 	filter.group = -1;
 }
-- 
2.53.0

