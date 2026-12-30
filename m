Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589805;
	b=DJY2XvPpmwr+pm1R73qqlqPZB6JK2ldbat9if92lWe7WpEb61htDTB1AVmay40Ht3WVz
	 v3CKCxZsrqeeOLczH2AAm1LuK7iA7tIzS/qcUNZMOvYTKDvp7xZOm0UTjYchcerk34+ew
	 lf8TxPAxAIRgg44OeTz+a1smh3H9YuYcacEprEkf+pUYUCRJtkuoBwBhssAfv/6V1Sy/C
	 Is5ug9rz+LqPJB8c1qF5sxBMa9eFgx+w+Ate4xTDMmIx8/W+mqb6/dkUF98zMeMh8y/er
	 /538CzgAGfGbEOcE+azEafQ9+KqRLJ4y6tIstV/ijly6l8pnzT2sA4qmJX6XYF7G6gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CEWamBoYjZ8/FXY4h6mgFj3IBQ26/RGxYQ9Nn1/K3XA=;
	b=iEuNkrArSA6AqkY1pSNFTcjdSvzCxhFyezNOed+kOYmvcpNbdZp+QqivP2t/O38Mb6CL
	 eBWQAm8CLcKeOhNkLDVX/LZxStQoNCRpzKgenwSve6s3VgZ+NuImARK8OPyvXu9GC2dpo
	 f4D2GwYdTpcwJBjsviI1i4CoAbvLnM639a77bH5V4TCGK6Hc4daVx59egf5y8oEEYstV1
	 rKNwiGEpJTJ/JdtbBU/6c4SJdwU++L2k2j/iaMUglTvCKd80vmeStxF1NrGJOWCWHCFNe
	 tJp9fMUcXJcGI6lXEgbdgUNk9jdAywkSkhOHEEne2LFRn+4pd7yDhvqfHMj1dYAmPCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOQaTgJk;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0AEB606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0AEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOQaTgJk
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f1c79c8644so4106107e0c.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 16:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798589804; x=1799194604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CEWamBoYjZ8/FXY4h6mgFj3IBQ26/RGxYQ9Nn1/K3XA=;
        b=SOQaTgJkqFlxUkL01vzmFXLb6fJe1ba6C2N4wkIhqlqZGMtZvMWQn2IvBQBAFyUj+6
         KgmK03y8gPNfYtZYZzDb43TiBDLnrTrAwQSS9pboHXtdcKhsK0Gocve+VlnEq0aaaSfK
         yDBskSbarPvKQouPwiEpOHU04s+iUDHkZPfdexsRRvJoEQet1NYLMMzB9zuTcdjYk9ZN
         0foFZb8JsBmgWuNy9ccXblsIjqLzYWj39A1LXwmJOlG7uJNRDqZZHp0TC/VMhWgqSu1d
         4iQd8U2kh69yTiF3kVGJ3WzFmrMXaVfowcO2CiJMgzSzEfkIWdCvadm/0eKUHQ/x90eK
         QLqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798589804; x=1799194604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CEWamBoYjZ8/FXY4h6mgFj3IBQ26/RGxYQ9Nn1/K3XA=;
        b=vLj/t50eGLrH4bgI2U2t+NhxIMJqaH1QVJcg8Ij3x7caYhZ/LG4GU0scgfJZ7M9EVr
         4DxXIptItB3y585Ei6HQqBl/cMWM8nHtx51CI9ystjj88l6hzzwY9JCaCDU6/8SCpZtt
         ljT02RcyMQnOOfcdCtSGzvKMIAbKprrAiewA1kHGsz1YQmVw+2qrpJEBceO5QMpAC27w
         DiZdXJYZdVOaRccsV8Vxu23G57xFQa4XMi/Z4YqXWQTdqD3wFgh69xI1s6GVX2NKFVGw
         o5ymPJEH8j+kvsIIGO5LrSoy7UM6v0aGBps4C/aizh8rypSM5soma2Bkb60k1BFkg6YQ
         /Mzw==
X-Gm-Message-State: AB4q+uE7jmIlxcDHpBGU7xqzaP1emJ2jd+1SWSQsjX88D4sWrWD9i2MI
	QOcSeyMp5QIhBR27+s7A1zjyY3HUCB1o8vuP795rtlNdHZHHE/em9h4sgOovjC0F
X-Gm-Gg: AZFdTZdyyZThooBJ7J+lJRIcuj9GGfJfdnOfzul+DOC+YcbVljQL5KonN8ZwbFy0SXn
	nejeqmgjHYHRQP+DKcyLOUvEfz6AoYu//AmAX5d9fKG4OK/xiX7oR+yFHMifscNOCsdcRYDd4XT
	0PAeWHWBOHWg7DmX6RTI3AbhaN/k1qdq6dM9wTEEnmj5qM67BwX6h/om8XxWlCwFCCAP35NQnbW
	YgT0vRAWC9G/JqiBwYR5QR47iuXOiEzqmM929TXyuygoiKn7ay9xYx8r7heo/rSTJ07q7KlgJ6+
	fIDWOAz3rVhFbogjpSqwS3IGTs2vGCRTYkAuYsH3P1h6TpGm1WRq6Tx6WDIv0uzlMm4oidk6O6f
	F3n20SmKPHWwtWNRWLu5oNAOaXuwG9YHELwZQ4EfyLYR1+J8Y2++bamBl3jqWxsKtjWqo91JIF+
	LPEtFGQ7B5Gln8/u1u8RWwzJsDtlsq06RzUCc/08EI+xeWXA8KephVwHbXssH8QfJaouF16dJ8v
	dxOZ80V4PAOwhcNtnGe5RA/2Z37mrnE9ipsMTKPzNc5n+Jgd8zDGseNWqvVqdac+DeVMGb3m4tg
	iPPEopKWV4gBydTDCVqEbr/Wr6qbtsl7RUNsThcOL2PehSqOq6Q+3vW3Z63rjnM+ECgPhUmMJBS
	R9dmJRQ2Lh6LKtmqsGGUSLONjSDyDrF98yWdLSKgukxH/H5bwPa5D59T/d+hAwYlZhYyFNy9N5S
	Kor9QZEc+9eibcCw==
X-Received: by 2002:a05:6122:3d47:b0:5f0:5036:2fe3 with SMTP id 71dfb90a1353d-5f1f4b072d8mr8218233e0c.1.1798589803704;
        Tue, 29 Dec 2026 16:16:43 -0800 (PST)
Received: from instance-20261215-222200.us-east1-c.c.amd-fftz-genesis.internal (106.30.196.104.bc.googleusercontent.com. [104.196.30.106])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d903b927sm9096584e0c.11.2026.12.29.16.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:16:43 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: dpaa2-switch: fix error-path port cleanup and NAPI deletion in dpaa2_switch_probe()
Date: Wed, 30 Dec 2026 00:16:31 +0000
Message-ID: <20261230001631.25616-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219225729.31587-1-davemadmaxxx@gmail.com>
References: <20261219225729.31587-1-davemadmaxxx@gmail.com>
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

Hi Jakub,

Thanks for checking. I see this was already fixed in commit
0822d2fe3826 ("dpaa2-switch: fix port cleanup on probe errors"). My
local tree was outdated when I generated the patch.

Please drop this patch, no v2 needed.

Best regards,
David
