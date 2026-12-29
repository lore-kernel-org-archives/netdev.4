Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503423;
	b=XvN1g24/JERnzOOwHegMpkvcCdiugZoHrxVhG55KK2nNpcAQ3HrwFCAfELhLWIRuofQs
	 V0aEKb/HgMRfEeFUNSaSIMt+vqxj3u6WojkCjrjAXhBPKNQNyP43tXm+PVeze2if2MFno
	 fpWQ1i1UYagf1+44dRxFRi7q/CdcpiYWstJg+V5PtrBUmpbAtHFLD6lMEnu17kJZfGWqn
	 sdvvgpm9xHynuKRxkKI7F38EXto+4nqWLUqdkN1vMQESDcIBeRs79pbC5lx0VXs7yy0LP
	 iAmAi2I1zzP4fiA88OrIJsh0TIvAB/izeWIJL5krFEaz1havxYJytIMzpTG7ts9b1zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sZCJmG+FZkX6aIijNS/O4DSC7G+EBtRVVjnjlusVLqg=;
	b=VMV+cKP0PS6V2R1IPg3CgjCOiLGM6kRNO3mBSCgXmgsJx/lzgC8BnBlZmflm0JNwPT3v
	 hgUyoKrs3OC3I+J4LqFDoyMDG+imeQdnSs3qtamDLd+Hr+vTe1Tk+GStht7WlIHWHbIad
	 mzBFEfA1YvuPZvF7FpuYZ51Q6Uagpk14Srt/a6kqiQspKqNnY+Q6nvb2/BBA8gRxFdIHD
	 sG493Byxyn6AiJy1xm4fmAMyz6J0ztQ6z3b3VT1WJxEibJIIS++Wb3VhGKFA3/5nTBjyP
	 HawT7t/v6yA49gR74HeLkvjalIwe72M42use9c2Y4zw2XYcLTOsYA5SmIv/iHTgIYAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHdqTwe3;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EFF606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 00:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0EFF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHdqTwe3
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so48879145e9.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 16:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503421; x=1799108221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZCJmG+FZkX6aIijNS/O4DSC7G+EBtRVVjnjlusVLqg=;
        b=NHdqTwe37pV9GdsEz8E0NC9r0CoYOadWohBeCMWvKNHb2dcprsNjbV8w8XmyaoTy4a
         X6SgJ4W2U3kIXGHPMG5PcvakWMT2h7WoFBTSGkit3pvblviFQIi0J+h8NEZ/wYYH5TDH
         PU9vHQkGghUq52fbXvIp75XQeeoF67U/AR8tLnW4f1+x7bCLV0fBY7RjxreYB3xfa05B
         XzFlgI6f1PaXt8tZ6nxE9qtxzImUwLH66HGW9cUBXDJCACMsQK7rEmodlJ39UDqcpP8Z
         SbCX8d5hwIM0b5oUUs3zawfm+SGBWoapTN/QaN2KdrSB1jcMGn6lMdShgRPp9Qnz9Onb
         Esvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503421; x=1799108221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sZCJmG+FZkX6aIijNS/O4DSC7G+EBtRVVjnjlusVLqg=;
        b=CSfJZz2Gm1LD6W5vYaDMfDd6aYx1AFGoJ7XC/IzDluEi22IeC5uO/X4Q7KrdHF2S8z
         xuMx/jJiKdQ4YvIS9tsajGoxHN/jQAeGoErnNFgEf4WDghxvClbQde/opMX6b3KK0bsG
         QWT1UErV+Y/sHqaVFBlCBKkuOkRVa8NsoIgl/gE7qEl+V3v+QV40WbqevMy/DZzq5Y+7
         3cuneWzEbkXUlcqq3l2zlVRIlmJsj0bFRaGrNrYaui9iqVx7uSWvuHJpcRxpHCzLwYRV
         HxrddjUBXmWThZwobg6DFJsrD1ntn+/kZFbrvPqKJvqhkJ4Ci3Esm1wHE+YBBD1lTHRX
         cqGA==
X-Forwarded-Encrypted: i=1; AL+hErFcXkbylEeWpb8ZlI1H3877tWjU61bHxS/4ln4wRKsJs/WPEjwb7E6UhVS3OVslzEdol8/DLAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHChjlOL3OuCb6caT2D5puRYxsPcgwmRqUk4uyvaU4mjWFUJn1/
	+JFSyTC0XUvIKA4yD2bnang6m8XqzHutnW0ijephOOo7mfarg9bVg4yQ
X-Gm-Gg: AZFdTZcZGUw1mqpiybNF9BSwGHVOX2k0j7qR6APH5NmcT/XZSgdv6aUBwufRVgTjbly
	dhE7vZ5qxBuxQRWCWn5SdoiBbnBfYPTxUh0Jx4cevfcsS6HPD0iKJKcuGGpCM2pwyhUBFKqmaD4
	0PG7f/tjaN4ilb6eloSqZYu8T3bWldBEIrqlZQGQ55/T964lGmZVFH4oE8LsAkH5IIptHmxYsTC
	/7p6iJQHnEZvdGX/gElPPzuJlnSTJKUKLcNP/Jt3T53hgauBQP7NKmBml47A/DcMqz4PUUrDc4H
	wKG5+usJjsRgVerPWPRpSjl7cG0poJ9fiqaRPfcWBLezh1KGlZoQlaMDDuD7CteEHN46kHi5QRD
	A/4f2HtNCd+aVOvrDQ6gSZVOs/HveGJjP76IV+d0Di7TYBnE9ojdkHGjPC+PehkktHbQ4uI+Sqp
	cng3uVQF8HODSMVNcDat93WpJ89AEQs+HPRhpEJZMnUg+owj2z7vPD+2yir1K9+lvekuExGK73p
	afj4mxvw3ZoWrpbxUCxxLGVGWDJWzIor/BywPAL7nYyQ3cOO+WJ6kK2vZASwfTmIvYpMlszaoWT
	Ezd/hK2xfca+hMgkfuiKrjwsCDyeX7nKjRr8QDI0d88wlT74PMf+dVQHOv7Kw0BoSkDr52sBiyQ
	yM0edbua/x2XBBSHvXVkGHni3D1/72n2+Wjq8qSstzJgfgg==
X-Received: by 2002:a05:600d:2:b0:4bd:cbbf:ef26 with SMTP id 5b1f17b1804b1-4bdcf8b1e9emr251998215e9.25.1798503421232;
        Mon, 28 Dec 2026 16:17:01 -0800 (PST)
Received: from nixos ([2a0d:e487:147e:96aa:d701:3718:7108:e89d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm21211580f8f.4.2026.12.28.16.16.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:16:59 -0800 (PST)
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
Subject: [PATCH v2 2/2] NFSv4: reject id_resolver keys not requested by the idmapper
Date: Tue, 29 Dec 2026 01:16:38 +0100
Message-ID: <20261229001646.338502-2-titouan.ameline@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261229001646.338502-1-titouan.ameline@gmail.com>
References: <20261229000331.333645-1-titouan.ameline@gmail.com>
 <20261229001646.338502-1-titouan.ameline@gmail.com>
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
Signed-off-by: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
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

