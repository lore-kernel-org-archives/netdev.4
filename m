Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472400;
	b=eMAwG5GyuqSspJhHTpawypMXU31A2RfaztA6zspCwkBNA2Szlj5A1WorIPk9S2oBDlur
	 RvI8mSWXiLETKW7CaoXU6dQpeF/9jKqCcsZQ+J4zvEK6Lf737mSrI72zjjAelbrQ65cYJ
	 UxhmWZxyTTFikzAC0A81uaIGnyGcA5nHOSPXYoZHbfK8Au33DtkLqBBO0efD9wy08fmsd
	 OeWmUTNu/4pAJUotqZj+5JZ61cazs0qEt5Hm2Dxzu+CJw3RA/sbHtUZHgvZWGBLHKqJzc
	 QjERtl9bzSqbEzSJL17X4izAR16kZ+gEBU1bR1Z7W2DQINgPbClMA32MBRbGVVDdi1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dRA79H9kNJ9C8Sr6JFmTY0xO/7xSgefCn5otsYkcPKE=;
	b=TCrQUnEv2vOG06dl15nr88HiSPev3XRNhEgGUEloMfk4HyXfJr6L7erjKxJiDM6i247s
	 X1gcrh4+YBDyPHRi+HyAFLgr89twHoCGE7US2H367XJzALavhIKVBAJI03SfXh+4neaut
	 +rtSD7FzM+eq4JDxGiFPHkEMnDdSyuHW3rMAWVh2GLmZVc9JKT26AvSL6fVTUNMt9C4ru
	 DgBn+LmnfnJLrBsEjffoWQojkHm89O/anVY8IJ+mXJ2mlbCGqPUXlLg6w2yriG7tT1jRs
	 IGFv/cdij47rGlK3JitEj2IW2yIT/F7cZduR67uaJQ2ODoLwYPizA7YwKTtnoAELm/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0H6Lsk2E;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2569606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 15:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2569606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0H6Lsk2E
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so50310475e9.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798472398; x=1799077198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dRA79H9kNJ9C8Sr6JFmTY0xO/7xSgefCn5otsYkcPKE=;
        b=0H6Lsk2ExwdjjYT1JhoIHqcsy71btm3OtpOiWY2zbJijna66XFspxLj4x1726crYwd
         JTHIfXBDvxPejp03WoWdTevtVyrQBzwgCKe20VG8oNNvdCdS5KMYX85wgO0RFbN+WSiS
         TTEMsT10DTsNtVelLY0fEFRlVisToAMkrn/mDfoV36HoB22VWyGAAH1cTdAT1QyJqKPB
         dyyfSgtPpdRZZ5/6Wjz94yYNJgfyWU9C8p3WdOmjLnuGs2L20yaRpxjE8s8ssBsBju5m
         w1GtBsBwRpDORrBtKVEnyoIKUslSCspNb/k8CW110FtsRdyRaD0PpqvWWh5I3s0ERBkR
         2uKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798472398; x=1799077198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dRA79H9kNJ9C8Sr6JFmTY0xO/7xSgefCn5otsYkcPKE=;
        b=dlvedAQ0IaQAG2eoDo1sFFDb2lS/yKMEFKU7iz5Xk/cmixIUFrIMltOhtMdfK6nzUQ
         1n1H/Ng7wPKDCzX9rnyC/VWPBqjPSfCjBvneGho5REPUqTmLXVz6ablv6J3nBniPUDoP
         oCXkl3BDRMMFeXjufi1mSwYyynt7k1GyBhHUFxOYoGjpPVX3FSlwwxqJzHnLHubE+F7x
         mxpT0uOsNPnmj+I1977G5XRsyfeUzqhgvfzCLiLMpMdnRkAp6Rz27uirgiE1QfO8DMew
         M3UVHsQzZmGY1eedxwhXQyMuhYJTVtn1FJHWebf8DE+P7S5TlFJsJVN1ofBBD/k+6K3a
         708w==
X-Gm-Message-State: AB4q+uFdk9ntBOUi6oxNfiBvV+PNxDSBA3Jvmp4oimfjGSoglBBm8gZ+
	IIzTs1+aWvqMovWC/PUyl0QPfP3T0QnZjDjTz4yUbNt3orWOwNO4loOs4qvWnEQwHBI=
X-Gm-Gg: AZFdTZc4DpAXv5uM5Y8gO//7E/HI2ufoJbhngbYtmxfz640oMewst8LeiBqFhGzyFfo
	ZsE4bKcBiH78g7FpHYXTjcaOmgH5a0qmomeQaPnbDLvzwF3BVLC2fSgSPntCUvTesZzgJpdrqWA
	Hcykq3ltTMtIJajxoBTAxv8u2Z8KYOVkcFlZgmyXQOx7Q1IKmFMmbnnVCwMPJsgvmQ3J7bmcFJw
	QOdzq47nLEiIK8c8QXiX+UJgcozKTKXB3vdWoenDTJOyu/QNt9EaV1fGu6lhAyNJ7cKR/FLzr9a
	3No9pzZ0cigm4dkR5ny5Y2GHHWnZjZZe/J/h7/IQO+ONYTNk1Ix9aCYEKMgt35bVislJ123lGUl
	7NqQ8B2WhPqioo9ZhepzSbZAwgaMoWfQLLhClazuL4tBX+g+pluVDHzWNMC4MgDeGpftxi+2n/E
	7+dPRebvSiCDarRbUJta3q31CD/rAx9Z88hOOlOYoxVfA+KOUhTe6Ncwse7BLhybjeghZVvpqMi
	HgjPqM7ZIk24xJv2u88VhaFrEYTHwzzevAVgLAWYJPDTn0WTQ58O0tS6my6jJeGZ5wSkKLUoyl1
	qNV9/xJM3auAsMtCd1z3TGN4I4hgUTMnu2PBPIRAXA9BOVmSZfJ9McjlCADQjyN70HedrG43tCL
	XW7KdkZMYQhXRJh81Y0vxq0yIRsPCFlcqcH0xvc4JB4rLGcOrqzELr9A=
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdcf8aa30bmr307363555e9.15.1798472397958;
        Mon, 28 Dec 2026 07:39:57 -0800 (PST)
Received: from kube-dc-bastion.. (static.47.218.99.88.clients.your-server.de. [88.99.218.47])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm709268025e9.11.2026.12.28.07.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:39:57 -0800 (PST)
From: Bohdan Tsap <bohdaq@gmail.com>
To: netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	dickson.wu@certik.com
Subject: Re: [RFC net-next 1/2] tls: push pending open record on close
Date: Mon, 28 Dec 2026 16:39:53 +0100
Message-ID: <20261228153953.3448173-1-bohdaq@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225184143.1976951-2-bohdaq@gmail.com>
References: <20261225184143.1976951-2-bohdaq@gmail.com>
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

sashiko.dev flagged two problems in this patch; both are real and are
fixed for v2:

 - sk_err and SEND_SHUTDOWN are read before wait_on_pending_writer(),
   which drops the socket lock, so the check can be stale. The push
   then just fails in tcp_sendmsg_locked(), but the check belongs after
   the wait.

 - The push should be skipped where tcp_close() discards unsent data
   anyway: SO_LINGER with a zero timeout (otherwise the record can go
   out right before the RST, unlike corked data on plain TCP) and
   TCP_REPAIR (in TCP_RECV_QUEUE mode the send would put the record on
   the receive queue).

With both changes the tls selftest passes (978/978) on a KASAN, lockdep
and kmemleak kernel, and with SO_LINGER 0 the peer now sees only the
reset, as with plain TCP. I'll wait for comments on the approach before
posting v2.
