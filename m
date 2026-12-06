Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562516;
	b=CGuQcIzDFcm2O7bwfOK6OMqrDtCkp4p/U+890SP1dh8gvnVQEXj6RuVd0wYEfcN/6X1T
	 r+SFARf9NA8Oa2RKjAKgZSIpo3Xk3K83IskW3VIuga6/UHP3KBlw1vEl4yf5U31IES0hw
	 umMntcFY8jsagGzXgchsOVvkfuk/SLFshbjY3kkXDPe7/rvXouIpD+Cta1ctZGO4URSiQ
	 eH4BkJGCc5kfGRnhqAYRMg6QpRGrcYG+K683XdWGiaOHZ7GcfV8NSl1qzkIyoja1uJoYQ
	 q0kxpmPAdZkMDRw9Amz6mnVrh6SNojkhzwvAGwd/paNnGPPEc8mPtVzOoPuegJdsnmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+p3idjRz9ACTZRUnz67dkvb1ZeL0DrmGGw8KhomAGJs=;
	b=Nf49YsJHdBhMw0laqzV/9FthwGhMze3OseH3BNfzjyd+MZttLCRGbNjXXf9HkLIAMQXy
	 ijcXY/V/SdtUAZCPIS9Jd41eqMvrygqQhNdEJUdMt1J+rpY3/q1XgtgkIbwIHq8uZyheH
	 RVT7Z5liWbfys/qLa1G1VGcjIoCKtMBcnlHMkx2FB08St9AZy80XeexTz/uOZZFlJ7fmL
	 iekbSvdLTkrXrWpvuQjCMqHOsvRAqDtWdh01YsMVH9uPE5+ta5+2KP6J0qJFylcA5MAA4
	 +NhHKKVeR/oPnN9WXJE2cEwDROHaAN+3/mC7KB7VNnNxVx3NRkdHiPqy2Eh1+9S92iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PY6vf9LB;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AC2606A336
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 13:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65AC2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PY6vf9LB
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so1084196eec.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 05:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796562515; x=1797167315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+p3idjRz9ACTZRUnz67dkvb1ZeL0DrmGGw8KhomAGJs=;
        b=PY6vf9LBGVOeOMph7iB6Csy8MmEBe0O2rze7TREGAjnITa4+6TNPLPXqTwAbc0H+Zu
         8gjCZH6VpdD61O42aFlJwBphEDD+7KCyL8/NhcAUkayTDJwr+UcDOx1McQZFzlKhzv7U
         fG1oM81MKta9yHUEbPIG8ylxi9m8fkjcv/emy4qhOURPqWiX1Yh0fX3jYYsyS0pNzQJV
         fJc9hH1Pqax4RbNGcKDOy/2vUY4YLZm1f7pJsGSvwEzwJRJa4a71PuGc4F4hUbXGz70v
         HRv2zxmlfvWJCkhvfUr5hS+X2nt8OmALjfQ1ggDJCBJ1iDW43kUFujlj3eJdTu2wvYju
         kjBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562515; x=1797167315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+p3idjRz9ACTZRUnz67dkvb1ZeL0DrmGGw8KhomAGJs=;
        b=r9qeOWV5RRoXCRq6opBvXQnvQ7LSza0D3OAhnEJPxtISr8SzAejNRCXphsbWbYDgM/
         +uVkUcslnrETlK46mYzewqqhh/ZNGZb9nFb1NRaOO6gZB8q8dx1zWZ77AxkoPCw0e5KV
         QoDAmqbDOV7HgN+jloOx5bovJ/55znXA94W3yYW9ejMPGOwlQcwikqwEeR/xk7eTDZym
         +XZYrGMMeBdNPFYem1Ktisa0MrWgS78emqn97OF3ydpw+SjBQaz/k24G5J4CZT2Sbk0g
         YJ9ihzvk3K6gZm+YUHIGD+T1idYNYbVa5t6vehWx7Zfui+xAJXvi77FxU7bb/UO2WRtJ
         Rtqg==
X-Forwarded-Encrypted: i=1; AL+hErFfdSJ9Q6z1f3qrXDnrv69RXBTAoAXGvD90f4OZzPuxS8muvPSm0jnjPCplpG+gDv3nOL9PDGU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuevZVop4QEWy5+CcjCp2tepIyItShkqALTGlPVqYw/oavzMLP
	zSNgAUKzaSYPLOJ0GXsGBCd9MiNYERPQUNn85Bv7Z9RsKY2/Up0SeJc=
X-Gm-Gg: AZFdTZdsmu6oxe9WAXKi0vUgvhqL1r+UDrNH7i3AP/lz2wKVeodb2qIxQ7ZWwy/F/X/
	JszJKoJPkour4m+wfiL0rvZVntobUkvSJE1bxyYLqiLocmKypksKGuna7hYHhN8Tjn4JMm+DSE9
	rJZG7ZwfHtnYpEinh5N7PWJ1b5yF56DnX+LwIeEKocBu7DCGOvurHiHAL+ILeaoyZmwrIoVOChY
	zrAeYUDVlA9GsymJHceptICG0iuUWLZ+SAwQqEQ7k0rJlHjnXtq2JPrdeJIsSVxnTsWtisrYH+8
	r+oteeZhsrLOLdQJ+YyW3stazH8cgcwma7gQE/Hq/BUC9JzD6RUV9kO5dVfzdMgC1ig+4snu3xu
	yqhIxWtbwpNQ9yKOLpl6kUyxKjTQF6G5tdHZ5DFfVDO1njAQXBL0jo/a0m/G867xvbj1mFsNmoN
	GZ7YxtWetHcQxIUmX8/9XC7HN/iKZ8RNdva4exKAa2w7g4QXqz9TXEfVOg5bqlTXpgycpm/OjMO
	uLyr/BXSHbHEGoqjj55Odv4azJ/CwYk+TuaoiYZTlI25NtUaZLmOC0OrBD+rsSKOEm8q2r/U9Jb
	58mwtrCCgQ7LKXZrffD2GnYoL/tDUuFmpQGWB2pFayMy
X-Received: by 2002:a05:7300:d0b0:b0:387:5482:9e1d with SMTP id 5a478bee46e88-3875482a737mr6922907eec.36.1796562515289;
        Sun, 06 Dec 2026 05:08:35 -0800 (PST)
Received: from localhost ([2a09:bac5:3fae:7eb::ca:21a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm31429378eec.5.2026.12.06.05.08.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:08:34 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Hui Peng <benquike@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: qrtr: ns: reject BYE from local sockets
Date: Sun,  6 Dec 2026 18:37:49 +0530
Message-ID: <20261206130812.245186-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204034736.44740-1-muralikrishna2444b@gmail.com>
References: <20261204034736.44740-1-muralikrishna2444b@gmail.com>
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

Both points in the netdev Sashiko review are right; I can send fixes as
separate patches. A peer that claims the local node id now leaves its
entries listed when it goes away (before, its BYE wiped every local
server); that needs checks in both qrtr_node_assign() and
ctrl_cmd_new_server(). The remote BYE and DEL_SERVER spoofing predates
this patch; one way to close it is a send-side rule in af_qrtr. Mani,
does any userspace still need to send to a remote control port?
