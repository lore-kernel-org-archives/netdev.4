Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232098;
	b=HdnZrB/PUsm3EoFJhATzwihdgS6AGnq7l4GsOcmtr+7GFccimL/7G5KPdXLthjXViMSA
	 V8xe4SvWayDHpf9EqsOiFPz4XJ3ORYUnNdDQ2rAf9J6qq+Og0D5ArIZqoRxWptjCvwtLE
	 Pi4cjFcUx7Ao608gGq9o6iAe/DQb21B9nJ5TxDUGYeCnFLj4QGQSQM3JdWVStEDrSLGqY
	 lQPEQTTCFBdmR1jYh8InusdNVk9fO7iCf4/C4nzt4eGD3pyiRaIhOwzFLZP5uBhajVnju
	 Oxb04YGpJY5zettjZAH7lXZndwGBPLC10RrixbYeCIYiXU9jeZONmhaYiDyQvWrUUyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i8HMglPRQwQTo10ynLnlipFCHHpOEPg3I16JgtW9w3s=;
	b=1Sbdzoqi4Cdd83MlhbpNHBMRo+4d8PVT50IzzYEbA5aD0KIIwnyri6fRZxLncddWfx3P
	 XX2SDqE2LxqsQtxtrbMKuTErprkjyCPsik9TQHbrQX1N56UkGA0Ni965P+WjqSfa/xYVk
	 SklcDAocLlT6J81coGNmhtg+hscyGSUD0UPQkx9+cjQnCRjvc4x22AaFIdM8sPVXRIdzJ
	 SKsXv9OLHUxvDnJZln4j2o1JsVVAWxt+qeOvhhy7vxOZ9JV3zGuPAxtH5UNwBNooCOZD2
	 d3oS9t5vj0khsCtKgEorLS7/HLlvJ8iO7vQtPWhA/t/ytSUs6gM3va6Kk3Ou8OCGtcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FOue8Vg;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A29F606A32D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A29F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FOue8Vg
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f020d0169eso14816745ad.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232098; x=1797836898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i8HMglPRQwQTo10ynLnlipFCHHpOEPg3I16JgtW9w3s=;
        b=0FOue8Vg5bnzA5jrSdW13zoFuFA1A46i9hFrEAhldCahNcXfgIt0khda3s7U1GTeLc
         xAtPG8zF5LmghjGVWVURD/rzeW0gMTNdLwVZtPLuuJ0qEf2UCFP6SZlIMUkVQXDss+nr
         cgtXupOwkds06I1eyCQhT39HEmsJNtvnwqX+NfOtQrymjBRttzOHJLQB7Pf6Z5ykzcBb
         RQXY/dDMd7iNJyttgmiGUrSVdShub2zyCVcGAZR+1llA7OI4BoxN+jVjQVnaxZw97nDg
         +yGHrTSMbG75/6wHf0K8fvMT+x/CRNTwElP6Z3bDFl9I29fgAXi1cFx8tAXiKw24W/9q
         5+UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232098; x=1797836898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i8HMglPRQwQTo10ynLnlipFCHHpOEPg3I16JgtW9w3s=;
        b=Urg98PNg8W2qnej7ZDJP64f4eodSOqTN/ZCiEkFpT3VR3kiU8yAV0nG4g0edwzODt3
         q/tVco5Kl115JO8wevre5XHGphQ+ON2uOYJxIo0yI/dSqcpAS1981ht6D6Iyl2lRQmU4
         SHCfl2KICPt/soyfmSeQfTZ4VcD4FeUXoaxXCuFAb+8NiE4HyJk3kpmA7dRDjheOoF41
         8D8Tin7cDabudzEqjmMZU9oxPEOJLW7bnG6vQtmIxWPktWnWsGpLn5xzMRoDUCqgapCH
         ZlW/jvTvUc/qDF2Aftvzuh+3+OjKmmY2fowL7uunl60A+OsVNG5xDmIdSSvXYASllF8z
         DqYw==
X-Forwarded-Encrypted: i=1; AL+hErFiZRan8yzJVbsa7GfQ9afW8E8zI6MXW/b70N1qX4EpLxCFOx5jfqkDLWoU4yj3g2svH/wKj8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhzK4/rQrohRS0fHOXJ4JjX2XgQ/zAJ0zZZ/sXbBz31eas6uC4
	KYZ2ushsQCDKdenhvKVBQGZRAM27BxXPpDUOeEh0HPrjTAzZMmvYhvlq
X-Gm-Gg: AZFdTZcSzgKfY6F/ZhwhL4BZRqQLr2mUeGcagwx8z1e1wRO8GlOSt0iH/qdI4PtL4op
	kNxOO/hkri+rTonQg0TfUwvmJ8rcgZ/SMbAF16gP3fVbLkPa5DVNQyMTUQIltrKxGJtgTNei2Kk
	JMAfI0GxFwlvXMGQ5HIjWW6GFrzV2kDTATXOhMlNDHuEzuRhYUA2kG7gBTxhoGBhfdTckkOipFc
	xMajGqBULyESsAPXUyYgwF3QbmKIymqZqYQIt6PHdsZRo1t+OuIN7ytqDopKMhKXHrK7qjTgVRQ
	ujAFj49vYcANnZE+JSeLwsUTeQDK5bAD80UGz2Q+9iYCobybyw92jzgqayOgBHPAVy2HDeRbKtu
	XtZk5nkalToRXM/TLkwk5lsujqM3kNGU5/VNQaD0Jo0O4DN0SHyytxJIVaCY6pT2lI5lKOuYct0
	ObUpFCFDqxWxvJ6MzwcCsmxUPivYlJhCqRyTV6InjUsmabLqIHrVev6ykDYlxe6UUzuHDd66LLG
	chL9dqboZ0XtXrzrpVIitAlAC0w3Zhu+3Jibs+XDtOL3x2oUGTSiQL7owW+PMFT7zb0ojqe0HQe
	3aq2RCxtpGtIIz3cMkJEYwwK/g==
X-Received: by 2002:a17:903:289:b0:2ed:1ef3:9ec with SMTP id d9443c01a7336-2f4a929a2efmr45226405ad.14.1797232097234;
        Sun, 13 Dec 2026 23:08:17 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bba958sm33761985ad.76.2026.12.13.23.08.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:08:16 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: require NUL-terminated vhost_wwpn in endpoint ioctls
Date: Mon, 14 Dec 2026 07:07:32 +0000
Message-ID: <20261214070733.14714-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The endpoint ioctls pass vhost_wwpn to strcmp() and string formatting
without checking for a NUL terminator. A name can extend into the
following vhost_tpgt field and match a configfs target name longer than
the vhost_wwpn array. SET_ENDPOINT then saves an unterminated name.

On release, that saved name can fail to match the target, causing
vhost_scsi_clear_endpoint() to return before clearing the TPG's
vhost_scsi pointer. The device is still freed, leaving a dangling
pointer that LUN link and unlink callbacks can dereference.

SET_ENDPOINT accepted a non-NUL 224-byte WWPN. Closing the fd and
linking a LUN then reported:

  BUG: KASAN: slab-use-after-free in vhost_scsi_do_plug+0x44/0xf0
    vhost_scsi_port_link
    target_fabric_port_link
    configfs_symlink

During release, t.vhost_tpgt was 0, so cleanup's strcmp() failed to
match the target name.  The object was allocated by vhost_scsi_open()
and freed by vhost_scsi_release().

Reject SET_ENDPOINT and CLEAR_ENDPOINT requests without a NUL byte in
vhost_wwpn. This also ensures the saved name and the copy used during
release are terminated.

Fixes: 057cbf49a1f0 ("tcm_vhost: Initial merge for vhost level target fabric driver")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..cfba2dc749d7 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -2477,6 +2477,9 @@ vhost_scsi_ioctl(struct file *f,
 			return -EFAULT;
 		if (backend.reserved != 0)
 			return -EOPNOTSUPP;
+		if (!memchr(backend.vhost_wwpn, '\0',
+			    sizeof(backend.vhost_wwpn)))
+			return -EINVAL;
 
 		return vhost_scsi_set_endpoint(vs, &backend);
 	case VHOST_SCSI_CLEAR_ENDPOINT:
@@ -2484,6 +2487,9 @@ vhost_scsi_ioctl(struct file *f,
 			return -EFAULT;
 		if (backend.reserved != 0)
 			return -EOPNOTSUPP;
+		if (!memchr(backend.vhost_wwpn, '\0',
+			    sizeof(backend.vhost_wwpn)))
+			return -EINVAL;
 
 		return vhost_scsi_clear_endpoint(vs, &backend);
 	case VHOST_SCSI_GET_ABI_VERSION:
-- 
2.34.1
