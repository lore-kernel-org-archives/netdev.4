Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296071;
	b=sakJZWMAiWP4fVKUShoknCnLON31xB6lxnwLh/8mwS4wRa2G3LO2xFN7HF7qxtEoaNS/
	 3JF77iqOX2E7C4xdR5hrhqkL6Qv1TUGaUeXWDr7OL04InGZhbs28fmQ413r7SkjxINn/b
	 LjakAYlXHRR8C0v82nDo59n2ZJv963502SUWbOS9MOw2a17NwaYqIap9d5c8ZGiWAdDQ8
	 +hG3hLOdigezc/wK6HA2zF64M44yYQ4wqWTOQ/hc8m3io2v3pl5wnGU5vfYsHP117wFO/
	 XEplb16WXmBqq4mt1Fy7VKHFzrHiX1AN9Ww8xe9Re8MdnhU+kfaqW0M8E0UylroWNtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nObX5vRLY94rCcO3uE0uTYiMJlLJWfbz+gpGJSgZOyw=;
	b=MwLjpvbE5vOfQIFMdarL9dsjWVZZp1FY7jAhsxz/LAb0IErHDMy6H+0kq56xNQD6OSCX
	 e2B1gFohm5HkUOV7FPO6X4R8vapfNWwjMaJcb4oZz1iCVdLp8C2g5a3dAXzEkSVgTq4N9
	 SWvSXdF4V8stPTANRYwzWPQ6v4o/+TmZjNOrmLG/TCqZ7Q9AEGyYvGpK/dtFljHaZ+0WD
	 YnYVI/2Chug2czuKCO17FLRMp1LBaRdFncKvmiYULEfhmQX5NMksrVs3+tlfJgV/QMfw2
	 jKSNtjSSavjwdKOCXc73T4693HqlxgAn34+5E7lbWw5qHuy/YnpIMV0z4dWenAhJGtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C/+4wOXP";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4A4606A69C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 11:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4A4606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/+4wOXP
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-49412eb1474so9526412f8f.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 03:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296070; x=1796900870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nObX5vRLY94rCcO3uE0uTYiMJlLJWfbz+gpGJSgZOyw=;
        b=C/+4wOXPfZmw0GQQQCWml9aePv06mncR7W3gqrOuIgr9aFcC6kDtbP5julEGG0J68Z
         g48PUzmHGZJfAA5Y5/DbAgUXQ2m+pgKtj6tup/pArgiuKkZy29C7X0yvBt2P3fh4D7bt
         lq90PSdt01k8LPzbqNqeN5Qn12N+bCSvXwZ3qVD56zRhR3waHSi5TUtj7yyAeUJlvBfz
         f46jqQbHC2ySjslGCYQRG7QR0pg1yKP2sy4EnlEK1oM8yzFDIndVZ7Wzwlrkb16mDFrF
         N0FCdFFJkIgc2zu5XjPWxEE3g2NvHT6f6KnjICfbyO25sRHsBTB8iRQIQd3v915yMZy2
         VvIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296070; x=1796900870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nObX5vRLY94rCcO3uE0uTYiMJlLJWfbz+gpGJSgZOyw=;
        b=VoSJuJuHwo1Z0lDvW1/j+/QxkJo6fXx9dw/hD8P1CY8LcvjnIyr0H/Mkgn2eOmIjej
         E8i7c1z7ZCv46V4bcHJO7NWbsd7cIk4tk8L4g5kfBvXCLWt0qKTXKH4XDxvPYNL9chf8
         rC2J4hvW4T9LQB/VTU2opJf2CQmiu8oNIrmDg6wc+EoKk4OCrWF/r8ndAXtuBIyhdNSt
         JgaP775ng0FYqtQNDjlTZPJNP6dqHOZ9ouw1ubEa35v281ab8UYOwrbTI/JzaIogviY5
         6ROX2TxlEBqI99tYSg7gCPDMT2RaSuzTHsgEO7vX/UYKAvskMTARiCOR7vNqmVrp/QgH
         W0rA==
X-Gm-Message-State: APuU4Z+LKRIczAPdRj3AazvcqCbSMeRGaZlO90NTm9dNX7/U6UQ2cEcK
	lcoVuDsdjWsmg+KRxCgST0a2pLGK+rDFCQMdrd5a7cfWTJG6fFQvunPwSaSbpELQNcU=
X-Gm-Gg: AZFdTZfL3gym8QyYBhuFPq/jKrLpa6vcpoPs15W6OlVN0UnyWGEkA0dhV4/NEwIoXQG
	RJUmKq/P4o+I4FGQIpoJn0zF2Guo4GGpuUptxTx9yN1TkDsfEZCsL4Vz9tnEIHCA5rCIpWNFznf
	HGJNh4j10ZTcluTpzVeqSrUm7iqRFTvVRBMeQdPuwGSR891RQZpKA0v+gD6kuXtqemSEEUTrBeg
	5/5jkv4+F//cf7TXMSfDQM8f86isfkNWstIaunA/1Gh/shdN8sn26Op5bXKcIvsOfeaUyZEXtZn
	ibfRD/W+udcKGj8E3cg6DCHSl8b6SbR8+vyeI78/5jz2SswBHigVWvu47TRlmbVInK/rJ6YrwEC
	AiDhfDJbGL8VK4jboU2CAZmvERQjkjPJUjoWsWRocNLG/jCObvLVlb74bKqEtpqvhZyCX4wVGme
	sfaUNEo7Ahm1aiYJoHvtlV2gYBiHUNfj5w6gOYbIE60PEu2cFJJzLzC9sKPHTr0cN6Gukp7YNLW
	pF1auNcpmHyBzqOenK5wSIVTgsQ3if3kvN64YSz3M0xR3nHPHs4jFUbPC/jL/zq3U0Rui3y2DY8
	A7wSJXO7Bc4Qnpymg0q0ZwKOay3z
X-Received: by 2002:a05:6000:1788:b0:4a9:1649:9eaf with SMTP id ffacd0b85a97d-4abb86e5099mr80974478f8f.57.1796296069522;
        Thu, 03 Dec 2026 03:07:49 -0800 (PST)
Received: from federation.lan ([194.105.5.28])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm83465790f8f.10.2026.12.03.03.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:07:48 -0800 (PST)
From: Mahdi Yari <m.yary16@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	oneukum@suse.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mahdi Yari <m.yary16@gmail.com>
Subject: Re: [PATCH net] usbnet: don't lose rx mode updates that arrive during set_rx_mode()
Date: Thu,  3 Dec 2026 14:37:40 +0330
Message-ID: <20261203110740.33917-1-m.yary16@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179627810686.3146.17258058159289526658@kernel.org>
References: <179627810686.3146.17258058159289526658@kernel.org>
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

> - [Medium] On weakly ordered CPUs this fix can still lose an rx-mode
>   update, because only the reader side of the bit handoff has a barrier.

Agreed. The set_bit() in usbnet_defer_kevent() is unordered, so on
arm64 or POWER a kevent that is already running can see the bit before
the mc list change, clear it and send the old filter, and the requeued
kevent then skips. x86 can't hit this, which is why my tests didn't.

v2 will add smp_mb__before_atomic() in usbnet_set_rx_mode() to pair with
the test_and_clear_bit(). I'm putting it there rather than in
usbnet_defer_kevent() so the other events are unchanged. herd7 with the
LKMM allows the lost update without the barrier and forbids it with it.

pw-bot: cr
