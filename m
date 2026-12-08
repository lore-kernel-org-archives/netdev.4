Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765521;
	b=wq4tuxxsys3cb9WfSWruVC502KkDdCImKj8ieWcTrvTY/IzmHgNZ7+MGVUjwFRULhPJI
	 6U/GA5DagZ2+WLORbCOaUnmfbeedCMXuJzs5MHyr3CIcjGNbPfoW03RYNCYjULCYjeh0C
	 jb5i+o7/jemqBg0j5W9I1kKia7BXUV+c+Lrw8BF3jzdg2k59/kobR4JEBpF0L32iCeBYT
	 EYPfy1V7qG+dO6dhSOyX/jQyNR9sfGkRYVIqBfT8UWEhlOFOLvXzYeWpApcR2Dns+cg1z
	 zFYxx8m2c6BPE/GuiPy5cDee5/9dI3EYtXoozi4efFVhHVNwGCumqFcZ6mg2szaRqcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nJmhOCykC3DTNq1fwlnWqzsQ39ed86NJke62qLNEH2I=;
	b=wwBSVZGwdx2FotM/c9jVpUQrXAz2OZtaUG4hek0yN5+fMgQXOpJgsQ0hTp9+dwFmN+b3
	 YcPPpbYIBwQUPGGey8C9vsnKCT+tOIKTy6j/TPV8qtU6qB9n9YKkh77uGYd/thGMIQYQW
	 iviSqqo1SVFTQpIcbSCtfCA6viTF7Sf61aXPm0a/vOvCk/JLMIg8aeoigSCaH0ZKGrt2y
	 /0I9Dlv/4tuaHSkzYMKWEAsvJ114RQtZvqb9qH9s6BPajNZRBoqWySdHO84U8Vl3Bfsx9
	 py52yKukv44/sI+iNIpzgdkcEk1wiSXOIEU4rwfrWEAlFOL+3HvVJRjTct5mDW7J4yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=sYy0LKam;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7586606A68A
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 21:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7586606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=sYy0LKam
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5adf7eacdso444846c88.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 13:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796765520; x=1797370320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nJmhOCykC3DTNq1fwlnWqzsQ39ed86NJke62qLNEH2I=;
        b=sYy0LKamv2yc9jru0NNN/fCBpLzcrNTbE7n7lE7daesaSY1YoXzvYFIyvJu3Up1BRY
         nZyNFLDuZrW2Ehzj3anDUnKtD3+49Vbf6ellAUoRI9+5/Z3uHFhF3uAzeuW166x3I2h8
         mD4UGRY54nH7HeQGMVLmDlD3Wv+wJgeGHX/UlI+wSgwIgpm18sJY8ZCw2pRxKHymBGFi
         WIb/LGM6rRoq1pGLd9U9JI383rgnprSLzWp68SuZ15SKPq/6+pUjIotjjrK+0PiVG8JG
         l/8BubmZm0Pky4+2fxKG88G0UETrOB8x7w6pEsp0KswLAb0ij2A8oB2QxT9NYt6NDVVJ
         2MXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765520; x=1797370320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nJmhOCykC3DTNq1fwlnWqzsQ39ed86NJke62qLNEH2I=;
        b=gINV2kt+zh9e3TOQhs0I/J1yyEv+cS0zW/NXlSkcUfdEycgCRsDjrqVXYEIdUWrl4L
         XkD7+lV/8WRFQ4fvpzQoapCtm8T6W8JskNojJBf2iSeKMrDDvkiTKWZ+1k3z7PREI2dQ
         4HYXZqPwQtx1PO4HqzDVhc45hRof/8WNVTryywHTfO6oah/Mx22sg+OSUMtgpczQ5QG9
         VT55agXkT4nwElena/GgdEUosG/DbAXBxrzexz3NLqrgMZUDaXHw3ifWxhbXzwLxJN8R
         E0ZZqnbeoBy60OpS2VfO3J4EcHWS6XqUwOXOcOHbTgZh3yl8mruwRASRMWiKBuTB0t3y
         d1JQ==
X-Forwarded-Encrypted: i=1; AL+hErFLEA0slwnoDmQ2ttN5OFWbr2ybyGPHzUi0JfuVCIGP5P771H/SYjHNiatJPZXB6aAl4N0T9/o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rvVYlFs99op2vADtMc0aLXU6zQE6Wb8R8d8hZmlNh1FRjypLZ
	4nT2Wlf1cu2H4ezIjWRvebHRavo9nx2/35JShVYewjJXibG39hRv4DnmiwY3Pewl/ve2
X-Gm-Gg: AZFdTZdCTxDq1qWtDTJJVd3YCU6t4YUbBOJmF7EKImxhkdVE/oB+leYgXJqxpPk9Yb1
	V0jy5QC6KjE+5z5bzH7GwX3Hho3yEm6kfAmGNTzNGx2OEJr0mDmk3yuMOjli8KMc7hVgax+gMCz
	kFOyUJ7r9aOiUYMNYYcgJnADQcj0xQCIeXcFvD10Kw6oQSuIiOR/wpKhQM2071nYV5c3U1762Z/
	UNfESJ5mS6OQAKS7XJRhu6gCfxYwQLjbf009w+6sr2jL+YoXrXrV7vEp5w1UYtnDTS5p1OxQUCO
	Mtm/RmPZHn9Roje2g2gLmTI/Vq4AjW/RmleSKJqSdALFl9DxGvLEpohtiyAJOspW77pHM8zQ89v
	xiDipzOYAyx+cfEuiSVd3xCeJztoQu6kgX3NNXI3Pd5gjAgJKM3ARAfaKr4Bwgm8Za3uRHZX1NE
	MxCNYziAGnSF1bXDG7dhtQ4KZBaev03XpZ5l4bX4WgiNOeWnTaKasT8jYow38PaNRKfucNWcXT3
	j8by4dQrSTJW9uaXqIZHEkYqA3uxOahrL1av7UZ8K/8uzFE9PAKa3PfkTFKXuZ5wANeDACYrELs
	GZvpepNDYyNrkkp2PdWMGpiwWZQzS3hAFqk3SHilOO+o4MuJt8xSSC3GSvxXF0NcOVY/bmTZdsW
	W6zJ/R4gpwXvLde9NcY30Nvj53VDCBzQHy/Op7UKH6UWrEe7fIfWrkmvTtjWw7U3EqrQyOqOOKn
	DxGSIgrKGCvEnino8Y1Q==
X-Received: by 2002:a05:701b:2410:b0:1b5:b713:5e09 with SMTP id a92af1059eb24-1b5fe845deemr411696c88.26.1796765519898;
        Tue, 08 Dec 2026 13:31:59 -0800 (PST)
Received: from gx81.tail3ecf1.ts.net ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm1483147c88.10.2026.12.08.13.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:31:59 -0800 (PST)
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
Subject: [PATCH net 1/2] vsock: clamp SIOCINQ count to INT_MAX
Date: Wed,  9 Dec 2026 06:31:52 +0900
Message-ID: <d3c53e7f6bab7d0c42d2874da22d2a9bd1407bbf.1796693971.git.ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796693971.git.ryosuke@ikotaslabs.com>
References: <cover.1796693971.git.ryosuke@ikotaslabs.com>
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

In vsock_do_ioctl(), the SIOCINQ handler stores the s64 result of
vsock_stream_has_data() in a local ssize_t and writes it to a userspace
int with put_user(). When more than INT_MAX bytes are queued, put_user()
narrows and wraps the value. On 32-bit architectures, ssize_t is also
narrower than s64.

Keep the count in an s64, preserve negative error handling, and clamp
non-negative values to INT_MAX before calling put_user().

This issue was discovered by the Sashiko AI code review agent during
review of an earlier vsock STREAM fix. It was validated on an unpatched
x86-64 kernel in a 6 GiB QEMU/KVM guest without kernel modifications or
error injection. Queuing INT_MAX + 2 bytes from userspace on an AF_VSOCK
SOCK_STREAM loopback socket caused the SIOCINQ ioctl to return 0 while
writing -2147483647 to the userspace int.

With this fix, the SIOCINQ ioctl returns 0 and writes INT_MAX. The fix
was tested with this reproducer and a new vsock_test regression test,
which passes together with the separately posted STREAM fix. The i386
kernel object and test built, while 32-bit runtime was not tested.

Codex assisted with implementation and VM testing, and Gemini drafted
this commit message.

Fixes: f7c722659275 ("vsock: Add support for SIOCINQ ioctl")
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 net/vmw_vsock/af_vsock.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 360e1c3d4..f53f58b6f 100644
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
