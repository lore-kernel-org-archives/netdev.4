Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980756;
	b=sKvYZJxI44V3ri04CuG/L5wQLoiSVEyFGJAZDDg1j2EEcXAE5bLpHeG2f1MRApviUO8P
	 aIo5p/IKJIQvMr8RAfS62ndQqLQ8rrFKtWuB04GAxdo+BM9L2vk14oacMkDdpNvcSlVwU
	 xnhZsuZ97ciQvk8Z57RSIf0ozv+7FikFCsjLJRJLBe4UU5UVxyXLa4vtoeJqnjEqMtDK0
	 G046sK5YjAXI45IWiBBP4FhNDaXL+DdgdC+Mxp7SF52b+kM6cXSVzISQJgS3+qOL/63zM
	 J0sXZyYLPYt1WufbyGtQ36xgGCx2mNP1665FOr6VVG4cOriqJjOJNr3dG+7LQnZNzjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s00lHGxK598MP4Aj1DsGOpN3AHRY9/e22eXtyeEPoIQ=;
	b=wvyXrDYTLGSMiNcEvDC44CUCPgtJrkRLSEHnKCOAut7KXKxMx6kOgLSYks90eGNpplsC
	 xat05asL0CXAzWgpi5VRejnHL4DPXox+kDgDt1C+FwqOXf092E3bzK20BDnV1hNXFjlCo
	 TcZkp8bkkG6MRLhD2dQ5K/9WT9Ttwg3XmWvYI78ue1Rz9Gvr+bf3+E3DErL4z4yUPS0dP
	 DhX9AMBv3dTrJXAxbUG8YKQlb3yWxNQFWEYGhSngY4YFVf7tR7hp9bC0lmSncfL0cAedk
	 B+LziIFtXaM8pvm22SgFHHfhVPWtMFcUW2AM1DZFQwKEuuRTVsBGn0D1yg4QRJi2oVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HzMRGMr0;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFB1606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADFB1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HzMRGMr0
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso828693a12.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980754; x=1797585554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s00lHGxK598MP4Aj1DsGOpN3AHRY9/e22eXtyeEPoIQ=;
        b=HzMRGMr0PLIPLF4VAGk/VlZnUGAxcDH5PmDai1c3WEh8S9hD2n4K5dF7czpRiROnx0
         ppxwKcldw9M+tiJxYPOLuWNOq/8ktrWAIyxRXbvQJ9CAcOssvihUHR/DjdiO/NooW/S2
         kLU6EGm2UIw+Wj2+FSkZcJQO8iAsyxaaJflUFAz0SfLrxV2YlKUbX0aOwSE0tmatEuqv
         tm8dFAWCuUvcnUpbF4t1DvrrVcIWYxxu02iANZbohAoo3x2WGVu4rOP9Gagz8y54/7pE
         O0T5+0Ye6hfAsaJlJTgCqhEk0Nt4kwpeHS1DyGgRjk0lFtYOOZ0hyBpw//fgkbBk4TUp
         27QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980754; x=1797585554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s00lHGxK598MP4Aj1DsGOpN3AHRY9/e22eXtyeEPoIQ=;
        b=CaV1q5Mh6K0b803AFxwEOQdpZ+7mjtBpZ8tUG/cgnNU7A++n25UoGZs3Ekrec9o1R3
         sDL/9N68O+H5kBqBtw1odlA/Qp5tcvl6szeCdgYuz+3RpsTqzWdvVkoF7OMgoguFIxKw
         A4AUTFJfDP2/zK299A+KMgm2eB/cuTZpqOljRwxI0IeoA5dv2s2qrqNCv0G2nxLY9E4T
         UMpawdOK//PMXj2LXVN0MXN70YVbTVnA6xnrQ9Iu2G4Sg+WJcN0WtzotTpSAktLp8Kg2
         mbral0hR/gXDrX9yLQip2YyIgSCn0Av2l85bSxjBCBn09RxbePCR2MEjoGA/O0KOkSsZ
         T8kQ==
X-Forwarded-Encrypted: i=1; AL+hErFDhY5uo1eqQlTWYEyh4XNEbWaz+vrdUt5qUwYRNBKxxsFmXXT+sFLZ2FtKAVPb4gMfYfLjpkg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqV6aBMtxshwTWuuyIMMVAzDnugrf2YwaTvMFyoLTEAND4lV6Z
	6rSCIqEXwOX+RFPSjzZivEpkVHyG4d0uHaUUY2tkGmE5Toyl1gxqyTGi
X-Gm-Gg: AZFdTZfGnEhrZqdRBfz6o7IKBGkRiDF5ZLzsOgMgyG/wCjw1YSgTlqg+IR7YwjRg/71
	j1GRpe8cMwW/lNXmxYEXBFGvA+/qZQ5qNavcv0DX7Npo/uYo+Nq1nXsINqiTUYMlVvVZw3il7Ao
	mFgzcE5QrYpGewUjxIgK7o4CiwyVIS99U3lvbG4eFeDuFER3So8EXsWjeivZQmdX97s3PSCTjZm
	LWiYrKJEWZPw+AfT5v9Yqp0666rKIT4adC2CsZkOlJ6diScCG9eBQ24TJyyIuK1NQB+5Sp4tp6j
	Z5uNnOFQ/2mVPN2mZImKT4nTfIV2Z+3DpijFqdiTLgcsGZrfpe22vGGJF0NDOMisNmH6Wzh96l+
	NQu/W2cUuxC0mibOTT6KxGStRFgTG+An/nZ2UcRQrsnEDYBjwx1u/okJ+R40hYTy9asegvBoC8S
	WuRgb1escvFCWHrx0uk0u24yJ/VRwO1oa0GfKEoQg2BkDTKnXRlAAKdKFeh5I3dKp01ng9/TjvC
	dTbTu6IH/sESsmyXMSEOri69Et6p7m+NtHuy1s94toIfy5zU2Me6AKA6Mo+TsZeWb/DJTJLyxYB
	PnVqFzrdKN6E+e2XBA5NmWA50Oig15XwpzkXiuKaJ2B+7id+
X-Received: by 2002:a05:6402:2b91:b0:6b1:c7d9:b631 with SMTP id 4fb4d7f45d1cf-6c16bf02a41mr1221123a12.23.1796980753911;
        Fri, 11 Dec 2026 01:19:13 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c1609437dfsm523702a12.25.2026.12.11.01.19.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 01:19:13 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 1/2] wireguard: peer: free packets left on the receive queue on removal
Date: Fri, 11 Dec 2026 11:19:11 +0200
Message-ID: <20261211091911.20305-1-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179586151692.3135.13303430947283381708@kernel.org>
References: <20261127102243.49405-2-apasichnik9@gmail.com> <179586151692.3135.13303430947283381708@kernel.org>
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

Sashiko AI review wrote:
> [Severity: High]
>
> Do tx_queue entries really keep the peer alive until draining is done?

No, that claim was wrong. They keep it alive until the worker's put for
the last entry, and the worker reads peer->tx_queue once more after
that. If peer_remove_after_dead() has dropped its reference by then,
that put is the final one, and the peek that follows can run on a peer
that rcu_release() has already freed.

> wg_packet_tx_worker() predates this patch, but the new comment relies on
> this lifetime guarantee to skip tx_queue. Does something need to wait for
> transmit_packet_work before the final wg_peer_put() in
> peer_remove_after_dead()?

Yes. v4 adds a patch that calls flush_work(&peer->transmit_packet_work)
after the second flush of packet_crypt_wq. By then no encrypt worker
holds a packet of the peer, so the work cannot be queued again. It is a
separate patch because the window is there without this series too. I
have not reproduced it; the patch follows from reading the code.

The rx_queue patch no longer says anything about tx_queue.

> [Severity: Low]
>
> This isn't a bug in the code, but could the message also mention the
> other effects of the leak?

Yes, v4 mentions the key material that is never zeroed and the
handshake entry that stays in index_hashtable.

> [Severity: Low]
>
> That list does not include a wg_packet_tx_worker() that is still
> running, even though the new comment says one can be. Should these two
> comments be updated to match?

With the flush_work() in place the transmit worker is done at that
point, so the list is right again, and the comment that said otherwise
is gone.

On the selftest patch: v4 says in the comment above the loop that the
leak is only caught reliably with NR_CPUS=1. I have left the Makefile
default alone.

Thanks,
Andrii

pw-bot: cr
