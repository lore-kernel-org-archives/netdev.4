Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365556;
	b=uWEHvXJWkkv26rZealbqo1h4yWCFzkjkWfc/SFcrle64cpOHweoX3tNsf6rLk6QAOX3X
	 c1yB7uXOSwmnhDqwGNaReW4gjIp3k9+LCjoHrc6VzejQnG0TWAFXxsZVz5ipTKS4fAMUj
	 eCKvzgIjnPGxdsiW7YXftQZMxRhMuGr4Teec5U0v3OIGRgUuToGHoIqdqLyw1/D+TURy6
	 2vynJ9YnsOLtOz/bgTjq+zymmOInHj2tYq9VpiuNf1oDqmTcm4Efr7WgN/U2Q5LM+Cp+Z
	 WwcAKojIFG9ftoMUeugJZXgE/oAb8yFuVXJA+EG6Hz1fI+nLC3e/gszeBJTw+ASS9AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
	b=i3NKL4xIR2XjVCX7Xy7TSiS3aq2jKCnCQ0UjakQS30YFDdDG2/j7sXmhyHV48ObF6SDL
	 Z3Pr50Kufi227MLUhtU0dHgPXG6jA71qj70s9s22mOXjNNMHeFPCzL/0aWNa1Ptrfcs/F
	 AvkkhwkyUoWPbenTeueOTm6nV3jr/wnMs0HBXC5ZX2AcPP+MpuZhyJzD2YCaryOhNvCIE
	 1NdjoasIbUlTPymPk/lG02F2vleTwKoZ5g7iI7nceXxjbLQxvdLA8nWkL43iXnfL7EPgB
	 NiJXb3OljZHq3cw7GP7SYZffYsY4ohNtM0JlmYhaAPfb4iX6VHjdCgcdFSfxnYnYTPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=mCToZswS;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566FE606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 566FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=mCToZswS
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso706905a12.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797365556; x=1797970356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
        b=mCToZswSxpKYtXr/nExkkuVkzfwUo//WLWPCKjTMW9l9JvwWa1e/48qnaqCGjbVAFJ
         e/fxw4gl5Vnpnwhm8j/RqfeJ3cpqcOUt0gbEeVQDmmf91+6T0UubUhEbMktpKmtvOIt+
         BXoNttqVqFFPYOxCGrow7lt1g49XQZjYBXaqKK6hZpghO9Z/BTPgse4V5vxRd8Zu0/L/
         LRClplWF53qumcLpw3UBve+XCcdltSN/72CL4sBACY0jt4/7/VBWtS6pAbZ9NvcBUt3F
         1ey+sVtZR4uhsa3rdpWxii1RpL+9SeDAAPZBrYo3DnVvzDn6RB1bhakGka8p2cZp0PJV
         wM8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365556; x=1797970356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
        b=TjDgFa9mRJfc2RsEEDol5QQrdno8XRcJe/ozrmSayy9gXz9sXaDwLlOa/rPHdvlWbU
         sbxn1XvHRhxfRu7hgS5wjfjYZSZzUlLn6KCHwQ9AAf1Pul8ZGfB91xCb9IPAy9NNWwQw
         DLW86/5F2JBCMrra28w+j2HbMZIjILCSUZ6e9rdpCuGJQu/99Ol+BW00us0iTCX0iFiV
         nKQBmNLZ3kSmlNtolLOshRC2nh8j+oo+/ap4LAQXqmknVgqPHGbdwJQHa18LWctYykyG
         pM1r2nmmjfeyG3PqIrT9gVDtyXHCcBbCOG+fS7rZA5CVigMMKIvrxuXhW3TCsN/iJLJi
         agNA==
X-Forwarded-Encrypted: i=1; AL+hErFHH9FYPAV9O/SNK+J1pUtg2Pn2vmZoNwKeJrDhAIZ9/WmcSYHcfMRVhGaE9dWYvtzIAXGUqH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKYbRdNTIhoQ/e6oKNED4yqQzaOlhbPplfukFMSlWKsewnidz3
	M8Hh65CVo57sDtXUA/3qPiWhJgxETz+d9iAfUVCl+iG8xRUongh+8lTmd+zwYDcWkzx0
X-Gm-Gg: AZFdTZdMDlMf9+auLBxusntCcRsm/yIVRLueCF/P7c1j9uFd65stPQUVXh+I6dnkvFh
	8R7vljnpGNzPCHb2m+tX7o/xDDVLRvX4TJl3CHV3x9s8VyoAViEvGRsziL09IlzMYCYVU/dswVr
	EJrw6wXGIoPnIMBA8XhQfyNRWWUk+yzLoDBv8nCiF26iwFBT+MXwongjN1MDsB7D1JX7S14SMfM
	xEEzJ3DC4laR0jjmyhy56SC5011gQrBefKGR4G/p8DWeMsBm/N+EO9OiwflTrHck3rUX1gWnfeR
	M630TESC06ANvLGNqzS0wUplZs0yVPV/GTy8yRBdMl5oDkOmiuHzIBpWk3c6ldEzIRze0OKMlFO
	eKms7Z2Qmgrl+Qo04VSb/+fBBg7aQ9koFw3CqJyiJMDoB4phGqcq+ZjLkFwxGPw34Z+bd7hMITf
	XeunKXVqYYNIwZt9PJ1gF2Xft6O7Fp41OqH97Dt81Z0JuGX9a4EPlCDRkR7hVbmZAFCvO+PMvKv
	XHaj8cfoU8ttEGrgq46TEYFAU6nH8ROT4YQOETCnn1EFDadjKmlXEgy3qT3PWtbDcgiYyBaEhOi
	BIBP4C13jbuReyg/tavi4EspRKa0CBUuNXxXKL4ya48gWc/WVNQ8vN9SMAYQhJvsnHU5aa8FlIB
	cviWZMQlPHrZy7Rulx/jMvY5euMYyA7u5eOK7IblrUYgPamzVrKQFs/pRcMotqXCTZEeSX5j9XL
	U2moqSmx3/dOAN6UoGhE3VoimxY9k7moegKQ==
X-Received: by 2002:a05:6a21:e105:b0:3e2:8c04:5f57 with SMTP id adf61e73a8af0-428316d7c4dmr329882637.73.1797365555627;
        Tue, 15 Dec 2026 12:12:35 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da589ae3sm268413a12.0.2026.12.15.12.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:12:35 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: sgarzare@redhat.com
Cc: bobbyeshleman@meta.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	arseny.krasnov@kaspersky.com,
	yudai@ikotaslabs.com,
	satoki@ikotaslabs.com
Subject: [PATCH net v2 2/3] vsock: clamp SIOCINQ count to INT_MAX
Date: Wed, 16 Dec 2026 05:11:42 +0900
Message-ID: <20261215201143.1215653-3-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
References: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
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

SIOCINQ writes the queued byte count to a userspace int, but a virtio
stream socket can queue more than INT_MAX bytes. In vsock_do_ioctl(),
the s64 count can already be truncated when stored in ssize_t on 32-bit
systems. Even on 64-bit systems, copying the count to an int can produce
a negative value.

With INT_MAX + 2 bytes queued on an unmodified x86-64 kernel, the ioctl
returned 0 but wrote -2147483647.

Keep the count as an s64 and clamp it to INT_MAX at the userspace
boundary. Preserve errors and leave the allowed socket buffer sizes
unchanged. With the clamp, the same ioctl returns 0 and writes INT_MAX.

The Sashiko AI review agent found this issue during review of the
SOCK_STREAM receive fix.

Fixes: f7c722659275 ("vsock: Add support for SIOCINQ ioctl")
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 net/vmw_vsock/af_vsock.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 360e1c3d4fae..f53f58b6f1dc 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1591,7 +1591,7 @@ static int vsock_do_ioctl(struct socket *sock, unsigned int cmd,
 
 	switch (cmd) {
 	case SIOCINQ: {
-		ssize_t n_bytes;
+		s64 n_bytes;
 
 		if (!vsk->transport) {
 			ret = -EOPNOTSUPP;
@@ -1609,7 +1609,7 @@ static int vsock_do_ioctl(struct socket *sock, unsigned int cmd,
 			ret = n_bytes;
 			break;
 		}
-		ret = put_user(n_bytes, arg);
+		ret = put_user(min_t(s64, n_bytes, INT_MAX), arg);
 		break;
 	}
 	case SIOCOUTQ: {
