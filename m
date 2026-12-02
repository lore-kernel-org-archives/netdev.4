Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239968;
	b=00cdWz6pfh6UcTRGwsr+Y2yunSQqxyoextLi79xQpvdJn4P/1TmAiYlQ/JZTxS5BvKH8
	 tKc/Uw9SPHUeyIJFctV5wZV9ESrySt6T9/WDdDUJ4KAMLG17WjZJEQc4/U4rJLIZLdjmL
	 Xrwnl/l4mSD9/WEuilQyROwAw993lYgaN2WY2UJl1JRg4hGrbqyRHLCTCXR/++SuLZu7A
	 lj7jxxLU2+8OPN5X3QNvIE05YwbSzuCpLXjsQZAbxUUIa6XHlsy9+Y/kWeygobTXFfv7o
	 bjCL+LRARNojI5lWQaqdP0t4aiIq3n5h2KCjBbzMaMAC7jp/RCF8ENYPG9qmrR1BeQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o2lRt5mmts3OZZR4IFJyMbRs5czxlXd+yQRHV4OlKt8=;
	b=EHRgsM4yK/afhcn23zBXxU8Sf3igONxMXhoND1F/+i5a41VdaLkSWbTGupw1ll/MmRae
	 MnVMp9ytAVLI1AtkTgoQHbqMAwTapcvb1zIjKoY0f/JADDZut8lsodimx23QPMTuHujaP
	 dQ10btqPTGIiuuQ3VE3ZmuI7qi+p6YapuW2jZgMXtW45uPrv4mnim0aAS9XM9D8l0MV93
	 ises8ITDz0I/G4XcxF039j7ALtpIJCO8nMFAMf6/O7HG+FwwRb8cDKq2/ZMdZvOz/dm/i
	 1w4kdphHvoJeDQwEZLtFXBzjyTr2e0T1/Euni8y/k4WSNKLXskCwQiHGP1eoJWZOhlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LeVCyfr1;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE7C606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 19:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CE7C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LeVCyfr1
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f22a8515eso1129751885a.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 11:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796239967; x=1796844767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o2lRt5mmts3OZZR4IFJyMbRs5czxlXd+yQRHV4OlKt8=;
        b=LeVCyfr1JlGW9RqfYj5Ktb1yH6oERvaVSAGTsgDep+4XvqYAsOL8xppqbeThcJXifN
         LuMVFRjmeipCRvT1wtD8SJL79EZFs1EL+ssH4+jGqFo55+7gT7RhZO55d4yvaov/3NFq
         5kAr7dRxLsOjTv/eUfYaOhOGk/KjHVXPTxc/V6rImVhLzwX8gAC1yfelYxYskW/ORAJ4
         O/QAI/XCc/WiDkXPNS7BSizX/YlAJHqhCFOHg95sdsGR5heS6yasAT7nLjyn/nG8CWYU
         mMa8O59i25h/dXuiEwPx+F+jRZbSxEk9pSVhd8YBI+IbnO66W8q/J1tZouMO+JVBQuqN
         taJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239967; x=1796844767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o2lRt5mmts3OZZR4IFJyMbRs5czxlXd+yQRHV4OlKt8=;
        b=PZuR+balmXUmBueqL17Pqo6MrqnO8wEb0sg2Hhs6wp1nr/6tFrG1FHRMflmHvHaYqK
         0/cb8eoVfKOsoFaZfpQTtRyS3VDXlWcGUl5QkPcu/kfyJIH780oNA/7GUD1knHSEb6G/
         CpHRdUridWfl8mSL0XbnXtSTx9jX+W/5U+T1J9SynhoYJSkGVn3DU5c8+1/OpHX8fzm5
         s1YoQ8CT4y0dRhSEF3F9d45UH4/vNOoJ97wWhZJJ29wVMN1UPzBuMZ6+N2qtzbLevw4z
         Y8H2b2vyVEKvaMVs1ZTOgMm+dBD/r08fa0upgP/JvkJEz8r4BuvVyAmOBouSgfjOQ3PA
         pang==
X-Forwarded-Encrypted: i=1; AL+hErGlNtA5sYRLwQG2XLGPNeseszB4wZcX2AEavDIugkGjf6TOB1zCYwWiuOWWVs1A4j0WqljjlWo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cBfFqjZ4/MpJ25KlJNijs/WhR0Ex2rCv9uOfAagd4i+4KWSj7
	sqUZFD1fF4XXn4xbCgrR7i9MLHK5hUtycHZAXLw31Sg2g9pIWgNK71YDPiXCFezZEMg=
X-Gm-Gg: AZFdTZdnUdXBPksxhcqt4X5GXYIAqMKB/AOst8Z7eHe+igPJ1uHk1f2WUOICVi06Too
	lOgYcEkzxBTkPQSsK6mauhjVCHfSL6577kB47hnty00TTADjB4gvf4LT2FJby2giiyVA/DJkO7T
	vlrVkW0IDO1lUGxPE3MLrbBZZ0ysAT14fqe0p90+tH3gKlAAi4LhpCWsblluXYBja/Eaa1ZW2Il
	W82bKwks5hfS0MMVp3AwLQUXzdb+CMSL1LKKHH4snFZUa4Ll21oVOHxrKM7nE1KG1dhs5rm9zFQ
	PzpLj1u9/IPWyu7Kx/TbFdDQp8lV/AsoWiNpqubv5Z2MTTwlFmcMXf6t068y7y/sAzOeTiwS/Dx
	yMLvMGK1+bmT2feAsFW0lHx5t6Pv7uKzW1uYIxjV9hPMzu4RuURIK+WeSISc3EPTz0ryzb62YcZ
	wRa1cGVbCoewEzkkZw4kAXn1TkoT+ad9r/TMvtqsiOSqSvZ/xKp3Q7vxBbJaFsSAs3QFpjlbQxc
	fUpMvohIuIOOIUh1vJ/b5CoZDP0Bnnz3gwXBDEGNuoNdEBYZo6G3esCEKenVrVQc+Fqlw8VHvWy
	FN2nQ4IbIvsCPUhZ/Za3601vRdGyll8r3Fv1Qa8rutwAFJGPzfG0Ir3lBN26tthu01EbKRGstAR
	M
X-Received: by 2002:a05:620a:700e:b0:949:735c:90c4 with SMTP id af79cd13be357-949bab1df97mr7322622785a.70.1796239967520;
        Wed, 02 Dec 2026 11:32:47 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb35005dsm3164978685a.11.2026.12.02.11.32.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 11:32:47 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net/smc: abort old connection when peer reuses RMB element
Date: Wed,  2 Dec 2026 14:32:46 -0500
Message-ID: <20261202193246.88423-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <bc163edd-c8e2-4fb9-97c6-1a903b47089f@linux.ibm.com>
References: <bc163edd-c8e2-4fb9-97c6-1a903b47089f@linux.ibm.com>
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

On Wed, Dec 02, 2026 at 11:14:33AM +0530, Mahanta Jambigi wrote:
> This patch is merged into net-next tree.

Thanks. I took another look now that 34d30f9e1f2d is in net-next. The
reuse still reproduces there: with a peer that repeats the first RMB in
a second ACCEPT and CONFIRM, both old sockets still sent data. From
reading the code, I didn't find a safe small async version, since
abort_work takes the old socket's lock while close can hold it and wait
for the work, so I'm going to leave this one with you.

Andrew
