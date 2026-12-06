Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576280;
	b=SbjdrVxxHXjiKSmTi7oouxHkNZztSwTUDokaYvo5w63aDoTxe5Qas22Ih0Lz7LQ9pPV4
	 JOJf2nVEjB4M1DkYChkCwl7uK3mhJnx4OBr/LjEUp0Cny2syDQM6gTwBVLXgiZA5Pn+wX
	 MnX9xaWalx1mCdAzVxItN23BWFav2p3UgWbSD5VMRITQjE9eW8c9oer7tEHaxOTSxM13e
	 oq1hOMbaO91QVKxvG8AhXVOfBIqCAw4BzxwuYG9iGLBh8CsU0yCAT3RfJHh9Lb1eyGwGL
	 xLrdMtoJQrBuzssPi5Z1R4khjfve7BbkWaR75W9hrxIQikLQ4lvgZetJvdmYaWzNYhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NXfAL5JgokjlV29Het1vff1KFyJItQJ1TV30bC04ssE=;
	b=TDiV4LjXf6v7hYaCr2dW7/EKV1bLVO+Fg/wa2SS4vIupfwAFwRvRK/PCZTtrZjPS13+D
	 gjIKM/ErnBYNl2NWCA+QvdXaozKNn90Latr+24scLYVx6+nm+wKtynYlvWR9IIZG/z1LT
	 qzqLvba8q2XGswm3E0KteZvfMNuSQDY1fsotXozkuMlmWLANs3WsVqsIv5Ln8VXKSQ0MB
	 PncSzpDvqSzg9lOG4maKtJJdtq0+VTiFYoAkkkz8v4bU8IC1hi5qHvakDvYC7CczGguLf
	 lbE9tGhxib8QAMWfEcRBjKz+tRIJj6ljzKTF9GQhXUY50lbqU4OBAaUBFOI8ZhXu1sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JR3NAkga;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDD0606A33B
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDD0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JR3NAkga
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1078131f8f.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 08:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576279; x=1797181079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXfAL5JgokjlV29Het1vff1KFyJItQJ1TV30bC04ssE=;
        b=JR3NAkgaiWFFlDix82XpkolJXJ/lRMtcxWQUMW5XXEiC434d4t8ouIjE1ogqpzWYXN
         So0XCE51Fzzy4jK8xriLh9lG2p7a0pwhxv9kRtk7kF7JMBCOXViE1lmHUmclTlfF5TKk
         quU29ts8ayX6TmJgP/FzXtCkKS4/Iz4o6T7l+qYYnsuJ3k040bAtoMHRPTBull8iAgDb
         X3Y0VVFzH7GeIlqGFdm8JK200AI3PDXrlKFd9QNnciayFeS2k3YtlAliYlxYzm/1nhvF
         9BYD4W7JI+DkmtGAfYHBvVcA7oUg7NK5T2ZVWK40bAk+RVfpmIsIis6eLLShr9CSbV4P
         TJkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576279; x=1797181079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NXfAL5JgokjlV29Het1vff1KFyJItQJ1TV30bC04ssE=;
        b=IWO4TWvir0Lz4N1UC4M8Pc9NSY5OBlAzvgpcAdnBweKK0OpuMdSi7eT7w91SyjKybi
         Y1AvAf+nZPvVdD4rikgitHUSecgrHkQgV/Ik9jgASJ6y/tKJf9OlFMCtBptiuCtx3jFr
         H+nqYODoDK5ac3TwDVLcrIrNxLjWcvnXz3VpW+GwVZ5nlAZm6bVe7gJTX+yp8uJOY6RR
         AfgEoKS6b4W13l9R/YL9A04dIZhI86UUpCyOyON63XQFX5GZZb8mmWncjQYJ3WQH/6qL
         GAHQJmfXO6HO5gGcjh6+1GH2I3shSNMa1bKxtVPUl83YbQsT7qK5kd5DXutyvX4pGxqK
         RjSg==
X-Gm-Message-State: AB4q+uEGkFiPlzcv7jN7Tse7TGrMqhuLCXDqFiWH+mn3DzzY61E2olwI
	ged4MbBZlp9R3K0xE39Xu/v0XvsVAk53/yQakO4TtAY3Fjnxg9ST8V8I
X-Gm-Gg: AZFdTZeQbqrCYhe+EVT+HPfjKYHjILGuaeuwT9Lv4oSpKsLzujirrU1+IKB82Mh4iae
	cYPFgf3mptO4Z5cF66alTHI3TCuJxS2fhEbHRdukkZEm0yM0ZqiW3tMFKw40clQ5YptSke18AIw
	p1ybPcQARJCxg5XL3XepQ6D/6MDOYjrL+mPwY197y7JAW3zFwKGE4KiG01eTBSgXV9vEaSHB76n
	BqY2PzBOeMJkpbbqxUUVB/udGnWV92DdOgUhcQaDc0LntqE8AwDaiNXuTKzs9tNIpLnx9QAXF9v
	VR3g8n8l7dERZFe8F+BVAAa6JsDw4zrtV5ofukwm6s0WyczyLYb7yklYmr73RhAUIrMB5Uq0Jls
	tEzJd3WT81AXRxbNM5wEbliYYi0+IYI9wZ4fV0YPor1ua1HYm8wwWDexrKGwrjetWX0pGjxi6ew
	WVRZXzyGqlSQ+001W8zqhiCFqCoXE8RzGqYX393qGUZjEpylzwZtp5TKdWk7gevuw2DG/sCbLQT
	XqBhUxnJxK+YCWwukXS2RrCtwm15zVV+RnLIZpIkA+zBJZ/xLhGD856gz1P0/F5T112wYAEyRSo
	2b4DGISUeu9ov8OSGX9KvyWXxQ==
X-Received: by 2002:a5d:6f0e:0:b0:4a7:a7d2:eb45 with SMTP id ffacd0b85a97d-4d1ebd964b4mr15209599f8f.44.1796576278691;
        Sun, 06 Dec 2026 08:57:58 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm17248991f8f.46.2026.12.06.08.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:58 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Sun,  6 Dec 2026 17:57:55 +0100
Message-ID: <20261206165756.71197-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSVZ+NbE62q_3SNxzp1yXk5CH=ODVBk9JmzWukv0WKp0qA@mail.gmail.com>
References: <20261204143652.386911-1-wafgo01@gmail.com> <20261204143652.386911-2-wafgo01@gmail.com> <CABOQOSVZ+NbE62q_3SNxzp1yXk5CH=ODVBk9JmzWukv0WKp0qA@mail.gmail.com>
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

Hi Jie,

On Sun, 6 Dec 2026 at 15:22, Jie Feng <hjf3108@gmail.com> wrote:
> The block does have more interrupts like the WoL interrupt. Based on
> vendor sources:
> SYSPORT0: INTRL2_0..4 on SPI 96-100, PHY/WoL line on SPI 101
> SYSPORT1: SPI 102-107
>
> Could be added later when more functionality is added

Thanks for the numbers. I think it is better to describe the hardware
complete from the start, so in v2 I will list all six interrupts in the
binding. The driver will still use only the first two for now.

Also I noticed the example uses <&phy8> without a node for it, dtc does
not like this. I fix it in v2.

Thanks,
Wadim
