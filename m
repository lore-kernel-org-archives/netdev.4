Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502728;
	b=gzZZPtTN1WBI99jJ0cfXPCr7VCDCd2N5u5zRW9EoBJRxY1Omx5ww0mpiDcAWUd4VNtca
	 2DxHfidPY8gAof5kXbB3u2yjWGkW9eV/ZsWmCyzW/dW3/1+Jns70LpIuMcWrrw4qloxEO
	 fUTJHr4PiJ7hPCbobUhzfK2SWP0le+l+uWfcsDtSCtSF/kR6Idg1cX74Hs2nmeSmVPANI
	 CO38Sx6C6V62UcaOwet+Gk8DWgYqg+lyntC4EWhdAtxLD0cVLH+SIm0JpTUx7UGoCFfvc
	 2jitAAk9W8cuSW1Fth6L2NSVQVn7awS3oPMK2cIeZVQzlF5NsraRvik1VIPz5zkbU6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rPasmAT2k5pU5OusQ6nOzDPTKNak5+DXlaaogPuYTv0=;
	b=KkYtzF85n4HxFWGTyvUDPWJ0hknpyuf03w3+r1Xfm99CHLq+uVC5ucGBc8vSYxjF3xpA
	 1r+HIMplUHMVq8mDpYfL9LSurvc7iqT0/PdjXkbBi6cEhdXtv3UM4zWyLseZOHTYrdDAa
	 Ky/fOlS3k5dE0+AkePB5kFxEfNx2OKqpwtCIGxabaCYCz5VGEmkfj2MVyyJJzFA5ziD0v
	 3DywBxSiHfUjHq2sbgQwa/V1f0fvfcj6x5FsWlpkV7tl1I/zV4bJVrBvckBBmecsxAuwJ
	 4z4mMpSw50/5PTVXi9NXKM//Js5Yrs3CG/sv88nYGU41hCmdv6KXQnKL/OjKxZKzMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9eeAapS;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44C7606A682
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 00:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E44C7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9eeAapS
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so51110755e9.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 16:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798502726; x=1799107526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rPasmAT2k5pU5OusQ6nOzDPTKNak5+DXlaaogPuYTv0=;
        b=R9eeAapSo/H80ZsJZu35pEkdcwW3szkZ+i7ktd4qt7wSWX2q9gmjXwk2m5YzqAoAyY
         hSRvJWJCUrVEemIyZLZ8hpiYFfhClr+qTph10ROMtykSuqtvIPmCekL5AJsDqNdk/DAT
         k/6QGuaO1FzSjcyfxYV187pjX4aGjQZnWZTtVFrq+St78h8EoE3/PVG7oWDbKciLk97c
         uh1Kr1eDUKj91AsP6XKCMtny4qZZNLtHkFScqDkt8sl8b3zre2dqmBqbmjf3kBvuELBK
         foy89WSDbA1xEgZg7Yrx13WnxVe7wOX9fhdlh/Ednc25bIJoepzXGdnObHn316bWuKkl
         jRAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798502726; x=1799107526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rPasmAT2k5pU5OusQ6nOzDPTKNak5+DXlaaogPuYTv0=;
        b=eAixKYo1S2zf8aEsVGKIdaFrdBTXa3tyXmzcXsHBIF/bnr3a4dwSqL38JUYZyHafx1
         ZZQgQrfg5cFhf+198nIajswbmKyuBGTQWSWr335xC5uJKxk63eGI4qWbTgQBRwr2L2C8
         CKZ9KLzVbEuzttaMEGESBBmUocsyt1WGerbFAAk2avNCafNN47iBU/x75/KRCh36Teh5
         CxwqkiMUA/Sy4Y1MqZg816B2amWA+jlwRi5truRRf+d5NH8JfVOGPzN7RcZivOaV6vLR
         unK7jVRTSbygDzKaWNe7z8Etn4IgwpsexaIAgVNAtOO+JUAj6twQ4PANdghq2s/CD02F
         KBdg==
X-Forwarded-Encrypted: i=1; AL+hErGk4/iOGZXmugEOZlzPkg/vCPU6KpCk2MllQViXHrD/1JW98M4QUyMbQ8lyXJYThfTIThLMkAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjW/kJGPTL3/rIJfI8Zs1Me7lt5z2/1DIVfNkNopFR84+3385n
	DLd6szeiTbNAUVX9jS4MJ8ujlotKHu7WBe4BsMsZ4vx9AuDEsn5KPNv5
X-Gm-Gg: AZFdTZfzKvCZc0uwaKGH5LC0/BgglEWQucHpurYv9d5sIlzlVZnWZVXkJrkaDjsrYUi
	VSAld2KpJR4PanHwRdxdTgJlMhSHt/gQru3QgIwyMnoVD1+A8gmQ9f/z6P9+XwoYniiYRPysFiY
	pbvv0/kIj1j92RwW2JbqAVQtnZ11fjeoOAWWqJHK3X3PRQ7Y0u8m8EVYaQV9TSBzAe11rgtD8cz
	gIAQTDAPDDAfXRlWTyrQdjPWiX0y+vEg0L+dHB0hGSPmEY49xvrkrxyjQJ75YwV07dNpfM27gmB
	5yj89NGsDCKLBb2gTSuU54RuHen/6VeWR6Ikr+iyrbRKVwY9GDg/jgEc6Gu9t/s+OL9QZGSBg8v
	gUrlFEz3YWptnwNwgFGUcn04kheBGQLE2V1mQkkS9XP8ztBMyP43wtXa2Qr+93TbugvyeqHCHbO
	CFl/6pZc5qQf8D9hrI/uN4kk3I6PeLPMU6mZeQGaIRqHjhz2M7fhOX4pGGFvDd4wUxgHrgFbh0b
	tzocVMvSI3a1ZJsdB52vejB6Rn8X7dss8y5RL5ByS2Agg3aJoLtF4H/gzeowL0iZjeuhHVTE07i
	vZN2QCpchpBPdYkbHrLKOK2rPpjP2fQhZIJfYawm/oTVzFaK13LgDwDRltNRNyPdOl5hd8hbUYf
	css3fQxqg0Ciq6Jha7dD/1ndKtRrBKNAl4dwmrn1mAf41ysJGNI3pyyRqC1WTF//3Nxs=
X-Received: by 2002:a05:600d:1c:b0:4bd:c31d:ba4a with SMTP id 5b1f17b1804b1-4bdcf85c60dmr247267115e9.2.1798502726260;
        Mon, 28 Dec 2026 16:05:26 -0800 (PST)
Received: from nixos ([2a0d:e487:147e:96aa:d701:3718:7108:e89d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm510940235e9.3.2026.12.28.16.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:05:25 -0800 (PST)
From: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Steve French <sfrench@us.ibm.com>,
	Jeff Layton <jlayton@kernel.org>,
	Wang Lei <wang840925@gmail.com>,
	Bryan Schumaker <bjschuma@netapp.com>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Thorsten Blum <blum@kernel.org>,
	Tim Bird <tim.bird@sony.com>,
	Yingjie Wang <x-professor@outlook.com>,
	keyrings@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	Titouan Ameline de Cadeville <titouan.ameline@gmail.com>,
	BINAND Nicolas <nibi8z@proton.me>
Subject: [PATCH 2/2] NFSv4: reject id_resolver keys not requested by the idmapper
Date: Tue, 29 Dec 2026 01:03:10 +0100
Message-ID: <20261229000331.333645-2-titouan.ameline@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261229000331.333645-1-titouan.ameline@gmail.com>
References: <20261229000331.333645-1-titouan.ameline@gmail.com>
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

id_resolver keys carry ID mapping results for the NFS client, which
requests them while using the private id_resolver_cache credentials.
Nothing stops userspace from creating keys of this type itself, and
request_key(2) then has /sbin/request-key run the idmap handler for a
string chosen by the caller, for the same reason described in the
preceding dns_resolver commit: no ->vet_description() hook rejects
callers other than the NFS client itself.

Add one, following the same pattern.  Unlike dns_resolver, no network
reachability from an isolated namespace has been demonstrated through
this specific path; this is included as defense in depth against the
same unauthenticated-upcall shape, not as an independently confirmed
namespace escape.

The id_legacy type is left alone: it has its own ->request_key() and
never runs /sbin/request-key.

This is visible to userspace: request_key(2) and add_key(2) can no longer
create id_resolver keys, even with CAP_SYS_ADMIN, and fail with EPERM.

Fixes: 955a857e0626 ("NFS: new idmapper")
Reported-by: BINAND Nicolas <nibi8z@proton.me>
---
 fs/nfs/nfs4idmap.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
index f629c397557d..807482be140f 100644
--- a/fs/nfs/nfs4idmap.c
+++ b/fs/nfs/nfs4idmap.c
@@ -183,8 +183,16 @@ static int nfs_map_numeric_to_string(__u32 id, char *buf, size_t buflen)
 	return snprintf(buf, buflen, "%u", id);
 }
 
+static int id_resolver_vet_description(const char *description)
+{
+	if (current_cred() != id_resolver_cache)
+		return -EPERM;
+	return 0;
+}
+
 static struct key_type key_type_id_resolver = {
 	.name		= "id_resolver",
+	.vet_description = id_resolver_vet_description,
 	.preparse	= user_preparse,
 	.free_preparse	= user_free_preparse,
 	.instantiate	= generic_key_instantiate,
-- 
2.51.2

