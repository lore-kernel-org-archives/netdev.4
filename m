Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843479;
	b=b7b1v3NkfStyaMvUfLF6Kt8nkiAlzcMMrAxcPvOE21p6ru9Xbi9gF0xOfZ+k8iT3+X9A
	 57ESVgqICNytvuOmgptlTLTOgdXsd+g//vxUxivzl6iHqJqo0sql4YDeOD4VjDOV7mHrC
	 DcbvvlU00Fbg2gGaS+e26BYFr1HlCX/gEspHFrIIwu96JXZ61iSBXoEY2msO+0Jc+iIy/
	 XoqCS8PJVt9qtNmVBRcUdxyvRRCvV8s/rIG16p17EMP5aopI6PBMMf3Z27ResJw6y7t/e
	 triMXYgET9ilfZKRXhHsa36MHYCS+eg71Ri/VoJcyg4F3dQwGP3QeAiRoyd2TUtHlrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IkC6VeyH1tRyeq2mOkr1sdPoYYH0ncFbHFtYGL6ByMU=;
	b=gjKquDi0VCGPaMtV6odmSCqsGaCRqzO2siEhKvtvvglWhkE42OCH6xQ9HIQBiKKcQb2Q
	 5NeG3K9phx9ENKAaQPhDZYQg/u3Nd5QZQKsMdb/8HIljvQdZtt9dLdpwgclRsUVvG/uUx
	 J9as739meRP0L8EQa3lh1aEd99ypkE06voafQE/su26IAyflnU72YD9VP3dLeLMIpjAd6
	 FXrrush7UDOx86/KoAyJxoEk+XSVIYaCEHuL2IBOqcfwUDcWC9xE+Rk1bNR1ZRZ29XH72
	 3o9V/nzYON9cJ7T5wt7N8U0GPmPSFsvNmHBc32iPlB2433qxbUGsP4hTzuSjeXXUBYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1HFDntq;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F24606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 19:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1HFDntq
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so2134587a12.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 11:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843478; x=1797448278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkC6VeyH1tRyeq2mOkr1sdPoYYH0ncFbHFtYGL6ByMU=;
        b=z1HFDntqinx6qlSaBGqzO15wyxvxwBLtJYavuC8ScEY9BRorGhTIpJumop6lD56IbH
         io1rnREUJDO+0M8SsYl8hQe2j+pglA7GD18LMPasJPZ6HLr0OpBeGiE9kkhXiC5MM1WR
         RjtTK9r7UHQ/4LQ9Zq47WIjb32+0gNko99DCyLQtrBilfVdXxt/cwBbPy8SbZ8FvGPYy
         i6DCm69dRHFWPPUgrM0C6IDn8vqCWhGVp6S8w8NYMT6pz4DEMzlR6cMLS8dOFASIfnHg
         Zh7Bb3SO14N/22GFgHk3WunQ7cMwRrMSnkim28GSAruRsYfQoXPt2VaJRiqJ8LmhU4gd
         mCkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843478; x=1797448278;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IkC6VeyH1tRyeq2mOkr1sdPoYYH0ncFbHFtYGL6ByMU=;
        b=IiuqN+ewLxIHatyYN40g6MqoLoKwgghNUXsPaG8IKT9eNvOpbSSsvqFIhAv/xZJWDm
         3N4iSpf89tkCjWwCBHn1avy+iOep6ATj6P6V9EJpU5PETX3IYk/nyoAZSHSWWBPhxIxG
         4GHt8ZJkQsDWwCcTfJimRg8zAxEa+Qd/9il5hekl7XC3BBgI/DMJt0aCO/zQDRYv25Ct
         I9EjP3u11/ud7630JV0+J3x8500MpoK4GjCucGLCkb7mc/sLIzG3ORMHFFJo2+pJTgaT
         SkkwM3g0jfDyCFyH1Lqcrcb0Nc89LtwjvJT9HNggxcd3+ucIcK0iw42hcUyNsbVMNkKT
         YUiA==
X-Gm-Message-State: AB4q+uEk8T/Ahwk+7lEy14UJQG9smzqa/qFVTPMBqRKEIYeOoIqiLpWH
	/sEqMeNXor0fF7xHLO0dj903jZWfgdYvE33aM3wssfsRNhMZG4mEl3aJ
X-Gm-Gg: AZFdTZcGLJ6DrSh3xm+yvZ507lgBJEUcE+N70pnxmQWktxLFRyeh0znsSYbGpRNDkJd
	w1sCZqnlRztg1kfIDJLMEMDMRj20lyLN9DS1HWezbIlxUsdfgpC3myAocZT4rN+QHvPonA753Em
	MiVrGUfkFtnrDDjq1sYqmGQF2nYy6eOJs7fj3OzhotI92c9j8kOfC4bVLFieorBkCibJ1/UHoQS
	rJzLFcERhBRlcTYbH1A9EAKN82zcdMEM3c1vQDMGggyVgwZrjZcETs2/fBXuVdVWOH6cJlOIhWc
	UJb7N02OSUuw0CtP6n0Kcg/SMFS2Kn/4ySwEC7izx3xv95gUqf3yEyb448KUQlu2F7nG8nF3Gd3
	KY2MUvWT7gyKqWL1QwtYaX6SSGIe8cY8IkMkpCjxl/7YxffzB1K5y+QuEkSC+ChBUYhH5zhlbb+
	BAs9GI1YNWCEc+wIqkFtAKkQezs1EbwVj6rO4yasnXV0yY6iUoSieLZTFfuxSFpH2nujZ9tVT8L
	B44dUWQjDWNP15sTLmrUWj8aHaJMP6pLW0k7SXksRS7oLUnGIOB2jelzWH0u60MtdVhmZko5drM
	A5NmZgg9ba4avpxxkdjBr6UD7gZoBqfYMKmGKmyEVlNKP3AnqKEdjHZyUg==
X-Received: by 2002:a05:6402:4598:b0:6bd:817d:a840 with SMTP id 4fb4d7f45d1cf-6be65df1669mr2139056a12.22.1796843477763;
        Wed, 09 Dec 2026 11:11:17 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c60c:2e0:4cff:fe68:4a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66660a10sm949274a12.26.2026.12.09.11.11.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:11:17 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 2/2] net: bcm4908_enet: disable BH while open() fills the RX ring
Date: Wed,  9 Dec 2026 20:11:06 +0100
Message-ID: <20261209191106.3446637-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <73deb5ae-4254-4caf-8dd9-8adae8409a1f@broadcom.com>
References: <73deb5ae-4254-4caf-8dd9-8adae8409a1f@broadcom.com>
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

> Another option is pass a flag indicating whether we are calling this
> function from bcm4908_enet_dma_init() or bcm4908_enet_poll_rx() and use
> netdev_alloc_frag() in the first case and napi_alloc_frag() in the
> second. This would make the BH disabled section narrower, too.

Thanks, that is better. I'll do it that way in v2.

Kordian
