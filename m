Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761402;
	b=H3lluKOvn5Q2FAvo36cUKcoMgUIqB1cHKe6yNNH3kXNd0dus+or2F1XhZjnSa162XPZN
	 Ccf46vS9AYKxV0d1q3XM664Yw+1x45aP2fgYbnLQNmOhxLjQwQ7yLM8+1ONw+z3FtN2Xh
	 UPi5ASCBT1ji9u3YyuH4JaiNkSZz7pDkbVR2fiW8546JtqBEOPro5fQa0fTOFsvpQsNt+
	 jMiVFCUZoC/0bMexat3WqMZkOiRNAe1ct3amnjBOaL1eIGXaV7kyiFcDVKWeyA3hhqYHK
	 7hSWiDABEJxd91sK4l7TvoHT/0/Laiu91tfOsDvvJnsnOmc2RR8GoMHKs9fDLtC1QOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ypgkBXhhYHSUukyKf0xNTSZ1MBU3sW4iKKBz0D14MWc=;
	b=bAmPY1YvgNfxN31swA3jcUE5Oeq2Tf7LQgyhOjO9zrn8TrMEhtU3AG8RfK1O3XWYlBJE
	 PyXdiuc5CH3vaxY01CgpdiT3SsKuyWeRoFij7fR4Lmc9G4hFcDctfVIg3Vy43XeiOBPCy
	 bmrII1qeGroaaiR8ZENNTYjYkBKEFdmViTEbXRTlL9RfoQXKL+U2/rqKY+ygcpxu/8uG+
	 eXat9mOilwavWGDR4VSWzbHYPwGpdfREKGRiQw/UNlm79HLJHgqoUwIN3pg8IDq16RWuf
	 1o5orY3BOr6n95wCMknIiDZxDy19uZXozHrsg/BEf4XArwuXJeGVF+RjolRoix1TiQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PObl1c0f;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE4C60A2617
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 23:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE4C60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PObl1c0f
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so76753555e9.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 15:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798761400; x=1799366200; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ypgkBXhhYHSUukyKf0xNTSZ1MBU3sW4iKKBz0D14MWc=;
        b=PObl1c0f33l0o/6qF1/HCCvuurPJFE1B1fSYmn+r4j7/5pE0BTdfTPfyVCytJLKnp2
         wBBnz6vkMdYP6VcauGAEKLlGqutZ3x06wuyiVlH94EfOHx6f5TjAnZOGQ0AdzUTkH385
         Iy7VGrNx23N+LwaOsL+pUyUHGFtCvAbYa+flViswnUaUvX/Pd0aTgrJ//PvDL4wmD+3m
         LXqn4vRAmjdvbktVEaPIGgaeu62fLIbHHAb9QOUIlKSvqXkoE3xz18RKPdq2jQRtK98o
         BKsZ2qSpoF3u9w7aohs/84jfpUBZTkOyyPqIB2Ajg5I4a2YjiCFOUUUeP8Kkr4Tm3WYx
         ajIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798761400; x=1799366200;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ypgkBXhhYHSUukyKf0xNTSZ1MBU3sW4iKKBz0D14MWc=;
        b=00wD30WFHJ00EO4tLTBjswoNjavVZ64jyqZpCwPpDDExfZVHmevCWJPSwhPQAb5s1F
         ypST25qQM2Khp6sfDfSWBWXIO42StDLQjyrzCQm6ph8KAKFxNl1QgV8r3CNojfZlZpx/
         iTeeX6A92H9uVCf1dikpNTkGmISBgj4lAho1VC/OWqejmGzYMCod1T7EKqC9QIoND8ky
         RB+kV/He4jQkuV0Z13l/aaVX3QlHgw0FElE03bm4bdCnl6wwJAuNbDFjqjjwlVYKh1Du
         fbe40AygBe/AnUI9RHJNPnxpQJFPL6ERO8kYIsL63jOI+cHFWhwOpwHt+ytNk/NF3rja
         JHwA==
X-Forwarded-Encrypted: i=1; AL+hErFhg7Fl5Kvih4IdsqsXRIUbsW9w3jblOYA2nQIF15LFj28MLuaPiOxFDsKeXauSn8ePnnvFkLA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwuGlKOIWoOPhAdbXnBTaaTSZ/qj+bmuGygBX+/qKqtSmqOGnA
	Ll7WVHW4LwkdtZUR/PHBKv1Wpuejj6NxnEQKpQ0clkipjZhblgsZpZo=
X-Gm-Gg: AZFdTZdaiXAurvmVP1ZjTPD+kZB9ct6XNAAatLP2qt6QevH6+mYWB/SRmM2O5s76Oa9
	tqAVez3gl12BXSVQ7NpIWei6j8genfOFZxWLq8zYFZsUTqBfTtw+afWt7OYvA/uUj9p3eeEIqwy
	QcaG7VX9gGLNM7ksfOJD0KEwivFzvUmzenQ6IssknnTzuV9xKMuozOAP6A+w8oOU95OkjMUdx1v
	dX4ZJ2GV4I7fIP20rk3oVvXssES1tMnfbRWhRUiv4tm7upTA0EHqMv4KuaPx05/WiW9GhvJ522r
	6KlGy8OK82TqYKlv3siuNY+7UTNcfEt9S8XTrcRJBFTRe9NA6wjgdibkdLAX17MUThxsfFVpdUW
	gsuXBhnO43WSXGMtKB+h5B2V7JIcFviVj5ZmE+d5PM/GJA5XwPsGsokYKU25ZVmzfJ9Y4xbGOJm
	QYGFT3pGuqJe/tXQ/AFEr5Q621QBpjowd1jfePhAyh6Pcgdc7/QOxugBg9husS6zH47aRBDg0dz
	1TwP7IeKWlP5AR54Tt3tCXDdQDKElvItZ/Jhe8GvOIrX72kB365Xp985X43E2hm1LYYkZU2CX+e
	Iog6dA5GgbuRlV59LPZYB3Osl32EM8rTDRm2Gw==
X-Received: by 2002:a05:600c:628f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bdcf85c8e6mr519149465e9.1.1798761400041;
        Thu, 31 Dec 2026 15:56:40 -0800 (PST)
Received: from debian ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb3sm91337145e9.1.2026.12.31.15.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:56:39 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, stephen@networkplumber.org,
 linux-hyperv@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH net] net: mana: prevent integer overflow in DMA buffer allocation
Date: Thu, 31 Dec 2026 23:56:39 -0000
Message-ID: <179876139931.1340713.10194169769080809437@gmail.com>
In-Reply-To: <179874689325.3287.4289753144845558360@kernel.org>
References: <20261231195222.4076988-1-tristmd@gmail.com>
 <179874689325.3287.4289753144845558360@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

Answering the questions above:

- Discovery: found during a source review of the MANA hardware
  channel setup path.

- Not triggered, and I should correct the commit message: on current
  mainline it is not reachable. Both mana_hwc_init_queues() callers pass
  q_depth = HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH (1), so the product
  cannot exceed U32_MAX. Only max_msg_size comes from the device. The
  check is hardening in case q_depth is ever taken from
  hwc_init_q_depth_max.

- Not tested on MANA hardware; compile-tested only.

Given the above, the Fixes: and Cc: stable tags are not justified. I can
respin for net-next without them, or drop the patch if you prefer.

Thanks,
Tristan
