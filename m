Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111863;
	b=MG5DtDea4LBIW4sErH3w7+zKUoWF37rMS6AoLmXxe7eSMtlKZ54HZctnV20DPvpqKqRL
	 BJZXFVulI+XNHYliT9hG8yyCzyOU1AIjjz+wfR8Nrp3X57A3uadNPfuyYqU89iYteTel/
	 3RWcqvhh+mNIdtxzLNGfI6wG/6137+rg012Ojkv/AltRG2aUGwiaxyeROPSi4rFQxrmfV
	 noDYhQrvOBatMrhITdq1BKEmpkuurCn63JNCoGWoacB/QFOI4OB+ltpL5u44zIm4eVgYO
	 h19qYa/2tmzqAYfPrtGIdLXqVSewszEmvhDIfGchhu41GSyEGaWvRab6XrAqYR560lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=scrb1SisJ7DZbsYcJt2EZiMQkEdP95gsNAge5b4ctQA=;
	b=DdoBPn/oayGxeEI+lvr9y24QrKXQC4rbS2qBdNFdKzgj0uoBAY3QIPVm0tQvZ4ITwyZE
	 NXtdkWGVsLU6T6HZrQ7dVE4wzGY8x1o5mj+nL7LU7Z+3eYqVG9THLhLpzHixry3Na92Ky
	 aQ6sEed3jDwjSeJ0RWH3QvllrNz+bGXcBHrsusEIh6s0GAbuCnJ3EZ4/Vmnc3lWKg8Vbs
	 F+HTPLMFbxrapGBs4exBk4ww3o7guKBAu1Cu7563A7SGM8W2OhEpmrmaHe1BLMf38UGrn
	 rThl9n/tWEeBxlX/25lc7XiseH2mXoPrv05LQcQObnz3uVdTFZV3Fi7y8LSwXIJdbdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PlchOCfs;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92AC6606A32E
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 07:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92AC6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PlchOCfs
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386cf1041cdso11164569eec.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796111862; x=1796716662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=scrb1SisJ7DZbsYcJt2EZiMQkEdP95gsNAge5b4ctQA=;
        b=PlchOCfsVdeTaIINXyWJjIiCy6IJPsh+XjeVvMnLjQO+jGRl7SpBNQ8ILwC4+ywvje
         sX4Uwn2CCaJjmr8upE4R5DcAWh4GduR6rAgFXo9FxwxyiR8F6pko+/rkw69cKzXy6B/v
         aE/fQDJ4Atp/DD/PvI8HIsvGMtmqHwOOsJLX2cFGxQ7vkilfbCxdnEAeDEp5I5AZ0q1k
         YdZs8jWTT7rLEoV1MSwt3XJ5j4wghjHoqd0IIvdKpfwVQuGHEQbd7jLSZFWyUfGsE/uD
         ynVj5aOLOJEeRGxN4YdEiJ+Q4eq5Sco7mUBU7RVgXIcFMSJwKFNqwZGiWWPJqsyRadrW
         oAkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796111862; x=1796716662;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=scrb1SisJ7DZbsYcJt2EZiMQkEdP95gsNAge5b4ctQA=;
        b=n7mKUGnC/WqfnIqzH/syrCIKMyPM7nk2DAeJc+yVHK8iw4SPl3hT1Zas3GO285hVt4
         hiOLTGPGu3v2YUpekxjb3RlJIVMw+S0KuC+0ckKTGKoF/9saFQREZMFS/Lky8tMF9+wy
         OqeHJrRE1bcKBLiFio0TWjIgxGkPPxL9OeLcvh/PVAY1PDk5sETwQGQa/NH/uAyE02EU
         gBDwW2K+0UJgobYsj30sf4EiePwIxPjuoOlDGeujLZuN9yVn7BZa229TpK1vgeRPlN80
         rgChH7W2nGIWuWDUYVkzWKJq5GQr/CQAsqJ8No9SQnmeZs7zF4e6IQ2LcIKSHP2rWoAf
         WgeA==
X-Gm-Message-State: APuU4Z+Ej7lbs8zHL5NA2gy/QLuENAKDQcmbssO1svZPG11dlADwlkof
	jcCI5IB2OIBmGzONKnp46xUwwCwpNMgHy9nC6YFRfcuJBm/NliU3LW3v
X-Gm-Gg: AZFdTZdlzr3T9hSHvpE1bkvKvWUC9jdGPmW4p1eHc1a8NtzBIuuRG+nbQ5BiqtW9smn
	NRO6PB6Oi+1x13UTe+mOLMNfxV71dhqBusZswqPyQy53fcCYQiZzaJWiac5bp4nd5WHiapAC6BA
	VAt2W19WFnYIJ8ElbmVvUK56HYu/9HTkbhg6dwBYLP56clmuTkiRZZPtpjXDCUn101Wj+/j8nbx
	X2f4Y1753lIKgSa12oc5dPCWCGSEBeJmfGz5yWkPdqiEpxf2di3kvOeDJzwu0h+BOGRMR9yPBBy
	R4RmebMFhgtjuSKr8bx9cb4t0dffHn3ZLKxukOXNlPyZWXhRjg8A2/7sd7pLjqPpkYfOMJ4bBc2
	Ae2fstVVipp7jUqTvOHDa0B6+4t/mdPod3MDWiF64gHhhzkVk14xKcK4if8ldgYPE2YwAJMnuim
	nz2jFiDWkW+M6nnJeNpbDVu7gWm40rFe1pn4moIFj4ud0aPVHDsGLlnL0Dv9CdRF3wEzPzVoHWu
	ShEsIrOUW1jruLAjLe1hZYYYe3UDCKkskFYyWkqeWe/BJdpyY6DN3E/0lPjtOojkTruv1/SmvFQ
	5yO2tIZtfUTPeorTW+n97gEtgiXfG/H7P2CwIpYJRKN1NLzB84R3dFuEro2i1+R/gtgOgP4UMkI
	2AHHkzMXJbX8sXZy9M5IFNl2faD55Ep/neHvv1nGqp6KFrJUjSaU1HJxWBhhTb/UJFN/TogeX
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-3856fd57eb1mr36247811eec.22.1796111861620;
        Mon, 30 Nov 2026 23:57:41 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm112046693eec.6.2026.11.30.23.57.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 23:57:40 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net v4 0/2] xsk: handle two header issues
Date: Tue,  1 Dec 2026 15:57:29 +0800
Message-ID: <20261201075731.36746-1-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cover more potential mac_headers cases in __dev_direct_xmit, including
xsk.

Initialize the metadata of headers in xsk.

---
V4
Link: https://lore.kernel.org/all/20261129111056.11124-1-kerneljasonxing@gmail.com/#t
1. address Sashiko's reported issue by adding strict check to prevent
   packet being writting a csum value into the wrong place.

V3
Link: https://lore.kernel.org/all/20261127105347.72997-1-kerneljasonxing@gmail.com/
1. add Bjorn's R-b tag
2. address Bjorn's and Sashiko's issues - return 0 instead of falling
back to software csum which could lead to bad exceptions like skb drop.

V2
Link: https://lore.kernel.org/all/20261124083520.45547-1-kerneljasonxing@gmail.com/
1. address issues reported by sashiko
2. introduce 0001 patch to prevent the changes from 0002 causing ICE
unintended buggy behavior because of using mac_header in ICE.


Jason Xing (2):
  net: reset the mac header in __dev_direct_xmit()
  xsk: fill in header offsets for TX checksum offload

 net/core/dev.c |  2 ++
 net/xdp/xsk.c  | 79 +++++++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 77 insertions(+), 4 deletions(-)

-- 
2.43.7

