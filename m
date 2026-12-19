Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657049;
	b=srr1UfJUpEciTUY1cNKKhOCIIsckMvY7RGSm9NNbg/pB3gnPN23FhdKQwGzygLR43nzV
	 E01yKFQMi+N1rFwPkQ8+Yr9QQlvS0vMXJ9lblmRTR7IH3G+H5m2rHG+tK3h1bvVGzLWrv
	 oGV5P/KcRyRQe9gv/6jvRhBMJN1rPdL1HqiYGbgj0vdsVKq8akhzrES/Wp5kN1ka1E3aQ
	 8VZTyD0bCBFMxp6/7cew57CRJIDytLmmVeYjvh1XaXjTDnIhGKISyOEbsSFc/fs1d+neQ
	 KO0C2+EthPRGdGOrXHNdEON7zVpQ2Z74aRT9bcGHWNLAbxZqOSkFYCsBU48ybL/Sc/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
	b=N4h6XMGI7sW0L/2xpm4asHA5yMU13huU8K/v2sdzfZQEOQ121CYjVDXQpJj+jVF2TnbA
	 Kg0IdyVRc9S77oU2aTHEMTozQrtIjNodoI0LOf7W1ZHrwx9i3ByXuorBMUXUYk0Yzg0zY
	 TRGg026vsouK1Uk7Y2eY1LsB2FxMQ4Neg8jXNBMNaTggJrMhuz7/bwBSB/IvabV9Iu8tZ
	 WYkHltIXC8dsuw+p083zvRxGiF4xCH76sXVUfkEYHyBIkrN5+EAFN/4Sa+b+yZK5DQ4pZ
	 7nOxiOZLNPBT9ThtECya4pRXj1kE98ajqKy2mnvrHtY7QUWS/LhLNKl+jd9Dkp+TBfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=ab682LSE;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B05F606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 05:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B05F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=ab682LSE
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1ded16011so1526407a12.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 21:10:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797657049; x=1798261849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
        b=ab682LSE8UjaKZasFqzIZ1/hlEz8MwCuOnwb4uuS/o+m1uD4ewpY68r7V1U8eZRFaP
         TrHnkIeN2mc0GAcAtbyNiyO/nG3yDPGCZPAhXKxdrXExfR1tmx3Nk4syJOovWB39YgPt
         lNe6mf0QhTogQtr+jVhLEOdZlnYqvh9AuXK4nsm3ypOpGaZSPT+RfUCNUk6WyL+FYX8g
         0tdQmrPP2XLxEHlSs7yOpvsoaRPOniHXt9DQX7zWz7P6UFwb0pA8OZbY23wx/4QgMzQb
         kMill1PobnzzA5jDcbVHkKoY46RycW2/Crl1G0tGc2fXglFHWvTwrRrbrXbqoP2OM3EW
         sSHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657049; x=1798261849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
        b=rE8So9psqTuVhhIAgd2ultgRJFPXBZ0jVvTI+Y0/6VgBlWG7Dzs7ZHLfngnN9f8oXo
         9vqrayOMdqRPrLh45byfaF7Io/cpkHODgn4osgU03TEOqLbnr/F29btrcKHzlbV1ST0E
         RGjvhVlU0keun4XYQw9m6Ntx0vOP6m+lJ2ftMzbE/DNUK82M0sL+zg7tj+o3NVliR7Ep
         /utjHOCsOI6gAfWigdGxdd2fLkNbtIaC34EwOyq2+UKpTpo1hw+LgcY6GMubaNuvnjqf
         hdxFsJdbPaaFwwk/jRCfGg+h+lddpKX73JawobiBn4fWXdc+PFoLBUHaynvWzAVsI2//
         nNtQ==
X-Forwarded-Encrypted: i=1; AL+hErG+E4R1yV+bkPKLUE8V89m7c0M6K0BpnRQiibS4dhkoDHnciam/7z311/vbQrBkB2SecJEQZPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtdeSSacvfms5JFLhFav7FfANEiI+HBsCk6wXnbqaLSPufrSF+
	sajiewG8JHBAnCeZuwtq6mn5t8AL+HQ3XEleLRxUH0sa/hR3sNeS6qFg1GP79OWn+3hO
X-Gm-Gg: AZFdTZdvS66ycFSG35Z/Lti0b/jkQWTr1mqNTqYEsluwgyZeR6gZsvci/oQrBYaZ+ac
	89lIp+R6M8H3pJs5sIggYEPAZdf8OC6BqhUhJj94qiM93CgMuSN/B8BWP+W3USH/rp2VNil4su1
	jVd0vxmbby8Ts3/gjkEOF8qVk8pL1/dg0HxWYgry9dZHsBIVYn8zszbyiznSVPqNjForByMxd/L
	twMPkVYRW71tnpAot4ZAWAxbDsE79eretyffmoDqO+r+QYWUcglEzpaeedlY+cY92nBjZdYJlZd
	3w5Itl3Prd/r7TYvC9gJxnfc6511Ee6WghqIB+8GzVRhCPbis04PdQkFJNag6vJUWxjW2BrrqlE
	4036YXrdzV4x0QKFz9DtHRTp/G0ND8KN1aXxvUudMwJOpSvqeIJgC3ySquUnIg22WB7Skcp88io
	ZJg9gEeR7o2BiiiFBeNVg9lzK0tf3AtvdT1NM0EZlyphwLhoSZal9z2CqwDLDv7f29Q9/WtbJV4
	QwXbUFdqvmduU8Luf6u4aQN8/X/W2dXtl4uuUMLpbZCEXJYdTMqxd/ERxqdJNECMvumCjOhC3VV
	l0annbI3aauGYfNDY7mD4LF60YtS8m7DcuT2hg2Tc2QUpw06UESLQkzMiU1skXnvTJN39w9mbbU
	2RkuHw8owietE/2Y9KPZ+EMy9Og41NSBaw1wUrdrGMX7ApROfsqjY2Nc/kUz+jRFMj4KCroE+gR
	iRgRLPUqbhGOX49jm5DcYRcGds2tuO92Xg
X-Received: by 2002:a17:90b:1846:b0:3b9:740e:bef5 with SMTP id 98e67ed59e1d1-3b9b6969662mr494656a91.49.1797657048838;
        Fri, 18 Dec 2026 21:10:48 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd248besm1121897a91.2.2026.12.18.21.10.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:10:48 -0800 (PST)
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
	satoki@ikotaslabs.com,
	leonardi@redhat.com,
	niuxuewei.nxw@antgroup.com
Subject: [PATCH net v4 1/3] vsock: avoid narrowing the receive queue length to int
Date: Sat, 19 Dec 2026 14:08:53 +0900
Message-ID: <20261219050855.188253-2-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219050855.188253-1-ryosuke@ikotaslabs.com>
References: <20261219050855.188253-1-ryosuke@ikotaslabs.com>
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

Virtio stream sockets can queue more than INT_MAX bytes.
vsock_connectible_has_data() returns an s64, but
vsock_connectible_wait_data() returns the count as an int. A positive
count can therefore become negative, which both callers interpret as an
error.

On hardened-v1-7.2-rc5 with 2,147,549,184 bytes queued, a one-byte
MSG_PEEK returned -2147418112 before this change and 1 after it.

Neither caller needs the byte count. Return 1 when data is available and
preserve the existing zero and -ENOMEM cases.

Found in an LLM-assisted review of the vsock code for kernelCTF.

Fixes: b3f7fd54881b ("af_vsock: separate wait data loop")
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 net/vmw_vsock/af_vsock.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 782bcb2eb956..360e1c3d4fae 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -2480,7 +2480,7 @@ static int vsock_connectible_wait_data(struct sock *sk,
 	if (data < 0)
 		return -ENOMEM;
 
-	return data;
+	return data > 0;
 }
 
 static int __vsock_stream_recvmsg(struct sock *sk, struct msghdr *msg,
