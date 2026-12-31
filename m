Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713821;
	b=WFYB+oljVaN6s+zkUr/d2S3R5siA1CWgHzZT6QvF3El6GdfmrcLgRQAqHFuqVL9UlpGo
	 t65BuaJMe/XgeI1ddlhBhnY7lY6AUZBeWSdwwlPqgBoXT4iAGJrkgdcSbpBLTAJT66OyC
	 c7vpjEcVrqZWwFpEI3u+lPa4Um/CxwChpzUXqg8JOM2zNg/27Xt7kPqwQgxu/ji0APHmW
	 0+k4CBPtTeZ0FRCiYbtpfQS4WUyQmkXYGPVNPjd+0N8lnQu8c6AS+dtmpfFBPnqgWiRX+
	 NPiWQBPPuNzl59fcCh5acBiPwEU/lChim34Xtj3d3qTpy/rECvpKeksZf8ScG5sAsNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:Subject:
	 Content-Language:From:Content-Type:Content-Transfer-Encoding;
	bh=2BdMNIz4mMH5td6diBzh+1NoM9EtHC7a0O/rdM5qwG8=;
	b=mPGC5gWV+OJ1toP81UVrgcm+vo05OYssr5tM5KdEBZyMDGQKVPrXBUc/V561WL/Okpdc
	 QMbwkt0z9mqKJnlMs9FsRklG5Wxc0bL3i0NGRAjh1jPvKjgn+6UjSMWFrPvqtivfRM7ud
	 gd/ARCJUXbpfQzEyGxlSUIdYZro9Yucvz4QY3j8rkqCZTWzTKAjoq+6JOGJNsI9tEBPol
	 EsFJ97gALRXSH7YbEHuUle9XdY1BnjbDl0es2m06fEbVeSDhnnmdo74V9wmc/PPcP0XHO
	 6KetW997gw8iQvzBDXmI0+ZsC36lDwuB6ez1PoBJH7g7CxinKoZTzq2lrHVcx+tvCgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxe3OO2G;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13109606A686
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 10:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13109606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxe3OO2G
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f45de3b78eso15525745ad.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 02:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713820; x=1799318620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2BdMNIz4mMH5td6diBzh+1NoM9EtHC7a0O/rdM5qwG8=;
        b=oxe3OO2GN18BXtA1BIzpSjpCs0BvN52Lq8P2bPJfaMSoDoC1xdFxB8sj06cbI9f/N1
         YbIMwUXRMxZlDddWG+dfrWKGwooipkuLrKBnJiAqShYcCvShcx8b8OP3n4F+QV28bgXd
         apr02siIMfz/0vGrihztVMku46k4FsvPjfZRMYHLnh0N7sWOl1W403f5RVHSakhpAW4u
         h8HPntYQ9kcscmLJsjevNG6I3zNxJbs4L0zMnZNyhbJykp89lRowmq0GHBkLnvaPf0+1
         RLY+JNSAFkeJXCIs0rcLdwFwRUCMy4ve8XnhVNvb7q08HfvP/syYc9Zq9+bH2+7lggoN
         6SqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713820; x=1799318620;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2BdMNIz4mMH5td6diBzh+1NoM9EtHC7a0O/rdM5qwG8=;
        b=FRSb4ynlt6KH6svD+YZqHFRh1mxAv8l4sofvYrGSZJA87NAC9ZZCYgseDwxKHkWsOl
         1yBmjU8yRx0mO8FMB0n3peCgq650PzaJu015bywIuQeitPgDficvzoTVPxzCko8+OIjM
         BTaaWLmABnBECAvhOd5kmWtXlrBRKNfYRlOFrYKIX8b3q/dxvA4XwVJhdkgpU6mdb46U
         K7s8Om10vC63r4MsIOldV1DEisdcygqY3dOynr2IWibY+GjewDN06gDQqPCCNrIx93yU
         k4GqZcekBYyIvg45+zxq2dC0gmE6uUXNpIX/V4KwjKCX94Nghvcy1rB/AYISEK/Pmgu6
         BkaA==
X-Forwarded-Encrypted: i=1; AL+hErFCPvhZUCGZWZPOUehLZem0C/ZWOiD6qxNwguBXqLvxgEkIfKXEgfb2V7NZ1kSofEmB/4EW6u4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGmPaA3kl6bsYR3ELsbIT9XoiIDVT1i9hjTmoO8rFFjBRXVoUm
	flexCHn9CchtXZRcDd7bHahnEzHNGSZqsV9nhnFhIcy2t1jAUzwn6pD82/WdxTKV
X-Gm-Gg: AZFdTZddSEzKOzhGmwC450bWo0jA2K3rRC2VZ7F2OnFHoSUKG1sHpm8Qjwtxb6s1zAB
	IsSiea+p+z9hX+a7/umoyOoNv8r3is2ijKasWZFnuoF8YbO5KwBUGU+1wUeIMnooz2Rj+ZbGkpL
	jMXKlmyliDMz9mvxh1PRt2M9K0Iud6m/FVlr3iCYx/SHaLWUvP6qVDctwhnJfDSa8X6YLXWWNU5
	AfCEiRRx2HUbK7cE0mQmUHHYyKDdRm/bvpB2OHPEWSXuTJ+nXoC6PbFAzrpgqZOxh46VDe4WoMj
	e05IuUp7TPqIJqdOoiMg2QSO7kgUAh6si1PH45wKsfLiQWuX8rbkhkZvh04d5a6S2rFyWldJ1RT
	77UZMjKITmo8a28YJETeXaFXIItKYn/4ggRX8yRiwkQlABJW0SmmEPgaZg1ir+cw/k4w2GP8bMh
	Exka9dpLj+hXTLEeX/xZFSpAOzKfcKW4bMYA7/1zXn2TYdqrqDRf6/CH5GEGVyoPt4HtiIK4EfJ
	FMBbRbKqXZ779lX/r/QCErqvOSenGh/8BnVVRto7kpVYSWgibdUevUPd/OaINJBCeFSnCu8J+ct
	vmU2DCVqXjw9tH4A9Wnbvlgpf3sec89SBUQF66P9iA/6ehGVDEQz7qHaICdk2tfjDDsAx8SuetC
	jtVqk7CuFLDblqqFnCm2/pSQWZB6RktLGfyaB+YcBZ4c=
X-Received: by 2002:a17:902:db0a:b0:2f7:202b:1da9 with SMTP id d9443c01a7336-2f7722cff4dmr394937685ad.2.1798713820338;
        Thu, 31 Dec 2026 02:43:40 -0800 (PST)
Received: from [192.168.29.105] ([49.43.117.78])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm248324675ad.25.2026.12.31.02.43.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 02:43:39 -0800 (PST)
Message-ID: <1090bb48-924d-4582-b090-1d705f69e931@gmail.com>
Date: Thu, 31 Dec 2026 16:13:33 +0530
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: sgarzare@osdev.it, edumazet@kernel.org
Cc: stefanha@redhat.com, bobbyeshleman@meta.com, mst@redhat.com,
 pabeni@redhat.com, kuba@kernel.org, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, kvm@vger.kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
Subject: [REGRESSION] vsock/virtio: SEQPACKET connection closed after 456
 small messages
Content-Language: en-US
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 6.18.71 and 7.4, all 456 send() calls succeed, but the first
recv() fails with ENOBUFS. With 455 messages, all 455 arrive.

This is AF_VSOCK/SOCK_SEQPACKET over vsock_loopback with default
buffer sizes. Each message is 100 bytes. The receiver waits one
second before reading.

Ubuntu mainline kernels under QEMU, 456 messages of 100 bytes each:

  kernel     sent    received
  7.0-rc4     456         456
  7.4         456           0  (ENOBUFS)
  6.18.71     456           0  (ENOBUFS)

In a separate run with 2,000 messages of the same size, 6.18.0
received all 2,000 and 6.18.71 received none. I haven't bisected it.

The sender has used only 45,600 of 262,144 bytes of credit, but the
receiver also limits the number of packets to
buf_alloc / SKB_TRUESIZE(0), which is 455 here. From reading the code,
059b7dbd20a6 ("vsock/virtio: fix potential unbounded skb queue") added
that check and a4f0b001782b ("vsock/virtio: reset connection on
receiving queue overflow") resets the connection when it is hit.

2a12c05aef21 ("vsock/virtio: collapse receive queue under memory
pressure") doesn't help here, because it leaves packets marked
VIRTIO_VSOCK_SEQ_EOM alone. That is every packet in this test.

Do you see it the same way?

I can share the test script. AI assistants helped with the analysis,
test and write-up.

Thanks,
Rahul
