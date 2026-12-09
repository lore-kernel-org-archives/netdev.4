Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776757;
	b=COMZvif6xgg9Mcevh8CofyuHzMp8BeXKbDjETVePMzmKFGs2elcnoSao9ImVnayE2CET
	 goC5AbJdtPoe0enUhzM90IRx4PQ4mWTkMOt5kGUGf/dm4PMBlbAkz1I6QyQJosz62idZ1
	 KhRpjuXNJZOXKRtzkciK8oUWn003iQKf9YdnN6Gc4mbm3pSYe+EPfZjzIS9VV0+3e78V8
	 epUisPVqW9QgjpMSOK3talF4tkAZ6f8OhIN86KdBavhGTShYDwe+TQdvlt32peJekqiTD
	 uhWWo7tYjTi59l5ESdTtLOTkgRJBS9c50oxVd2iOhpibVyGBbeSeFf0cprMR1+8bV9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5FJqaBYcChUFIO9VCljJQAmnDeNoUSWcCeFqTrggAJY=;
	b=ZZuf3thEdQvX/cqs7Yfp5kTlFwJwYiAF1MCMLLIep0g3oTK26Pvez6qtQZP9+ENYe3RZ
	 xelRJaBkcBqcA2pmduUq7U+kit52+bCoL6aX/BWraLpHyx++IHXV4jg55jUOCRz4o9DaR
	 YZpMOSBf8GAPkIGJPBsXJAizY81Qj+MuYHy11qs7+cdedHNPmJsSkWT8O8ztMWnmn5yWl
	 9WhAI/y+gQEKpO53O9D6bho36NmNVRdU7V9dm9oWqiEuBeyZ9B5FMtSd0EgKNYiHEhNiM
	 EJws1XIb7CmIo8auQ6vDmiVUSBj4T/ojo0w/iHF7jccEqwovRigyJaMCN8HrthG6qIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unhiQd9T;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8776606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 00:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8776606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unhiQd9T
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso854208b3a.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 16:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796776756; x=1797381556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5FJqaBYcChUFIO9VCljJQAmnDeNoUSWcCeFqTrggAJY=;
        b=unhiQd9TapeApjyp9NC2X9UPi1/KTwPTyRumMT29HD3/iZgkFSzyox4LE6o776JaVZ
         k+RSt6ulW1IYnvvc/NeEFjJwxpL0TJkoZmInHbyMv5CTK+85QYZdE6ZUOUwHwae5kAdV
         JVACYBLYQkehF/w27LP6SrhTKLaznJyoHe5a06eFPeC4N7IZCddRK83+u6nJZeJmFTaZ
         brFfzUExrMoN8ZXp9L+ChJ4LJkN+1sXApjlzpVSShRIQfIaPFlmU7OC1r3gVChqr11/N
         D2bl/Dv1xbbqFeSU8eCgARppInam5IEmSf51CzQC/ww4DvZwEauoVOoGwomMARtRQMFw
         LvVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776756; x=1797381556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5FJqaBYcChUFIO9VCljJQAmnDeNoUSWcCeFqTrggAJY=;
        b=M/5U3wy+O5nvPjECvFgNlllpdg0edQUGK+5a5oCmy/dOy0O1tWvCkvVmIp+QVS5CYh
         jshMwQKKfYqAxCrgqiZDW6EXzX3YkWAj3i5XwF5pk0cBoPpCEe6c4g+icblCvYcKDpc4
         eMBY9OjLah2gc+BMizsC0MCWwWbZwB5nemNouMiGq/Ya5/IBUCnl4ZbDZBJnF6T/FtLY
         RIGWyiLRMs3T9OsrNNQbyFab+FAr9xoX+y26ZHPcZzRt4lBaC5v6eaOz9BB/Sw5IWDii
         3hevzCq6irDafsWHhmOlQmdyR6bhKjvPfeXWS4LT0eyARJBvFpS33S5pkt3X2Q+IVTu4
         7vvQ==
X-Forwarded-Encrypted: i=1; AL+hErG/woEQiZG+QNAqifayEuqXY2NHc5sMpp1BA9Z1tuYOk7sFKMZQm9GE3HO48fF1OCPtZpDikgI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtrEqXbJPL0Cg7LApj+3Bc8mWTYNneOIxVXEqYzPhTwBOz9ozr
	dxfsKa5jDkTCyziJjhx5uwXNvJZ+i9XU5HLHgfsezgj603Xkyr8ScovD
X-Gm-Gg: AZFdTZcPgaY2GBVo4DE2ZgQHhilaJk6rllEQGrWKYMp5aF4WTysKtCVfkA3gxcsb+ar
	LYvCYvxNYb/tS2Ho1d2Bc56DhK/pVtgbV68ZOCZ7LBo0lE5esyzWa+Zuz1uMpmfj7aHbK7aViXi
	mr+teFDDa744jrIzUlqG+V7oX61KNQ1put862Yb8MCNvBi9AJgdfitRc5oXuQ/CpjNCa81/ymAa
	0mbpoHc+eOo0NbH8yYpTVtd+jrhw03i0/TX/CDGrQNCUKHoBsVfurK6JMH17eeT3Ca2aih/RO7U
	y2WyoQ9GXT9viWGz1uV57onnK3VmQiE6EKhcmQKinjgsoKCWxS22pF6ZvV2gqbCCeEt1umSIPov
	cj6gbOFu/Fb+fy68z4RabYzROLW3P0MWat6Te9FPzDHES8s4FzbkqaN/AVS5aYNrq6Dfub08idN
	3E5zviQ9qCHP2gQcOzM552EsaJw4L+94OyaUU0HJsq5tVXwbndKD9CPaQ/KLehTamK6GlV3SNpI
	YEPbl/MqyPJqmq5q+0hPLB+xboW90dfFdqRP/LI4ogJAMoNXudn+rChpbs0/cTgOD+sJMYfiOM3
	RpA9uWqqcwfOV1K7RPn3m1fAT95EdAS0P1B6fPCe+MaSK1yX5zkMMTnFS4gRbYCJOiiXiYw=
X-Received: by 2002:a17:90b:39a3:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b86f1173fdmr1024579a91.2.1796776755918;
        Tue, 08 Dec 2026 16:39:15 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b870add77asm1173448a91.11.2026.12.08.16.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 16:39:15 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: Wolfram Sang <wsa@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] mctp i2c: initialise read bytes when no netdev is selected
Date: Wed,  9 Dec 2026 08:38:36 +0800
Message-ID: <20261209003836.1284176-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204024210.3013397-1-ericyunlinchiang@gmail.com>
References: <20261204024210.3013397-1-ericyunlinchiang@gmail.com>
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

Adding Wolfram, whom I missed on Cc for the commit in Fixes: (the
netdev cc_maintainers check flagged it).

Wolfram, this is a backend fix of the kind you asked for in [1]:
mctp_i2c_slave_cb() returns before its switch when no netdev is
selected, so I2C_SLAVE_READ_REQUESTED and I2C_SLAVE_READ_PROCESSED
leave *val unset on that path. The patch sets 0xff there, as the
callback already does when a netdev is selected.

[1] https://lore.kernel.org/r/axhZiQKpYJ-tlo3q@shikoro

Eric Yun Lin Chiang
