Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665182;
	b=VZIvLhuBjNiaFoq+75twYz8nG/aQzZ82RB2JzdOaxYFN1/n+xvc03/s2UHsUSEvz86zw
	 eQdR5+3Qh29QSIxyJpUtUpzapRoUAodb4yWiZjr8WRYIp3XNeEAUHI+G3DZJKqEVo9IpQ
	 KgcMWsPOeEJnriehQFa6naV/GgTBSWsVodhmKR5J6BZch/o0xjs69g6Ry+9tkTEnVviun
	 hsJQYJYJkGk61U9HzrKvPY8i73QoAfyzYpSNftV0cj6GZn6gtB2PGtUwPyH6b8GOXIOci
	 GNviI7yGU7grOC2823ire3CB+BYfTa0oAwrZuxHQ+efeA2SG/9hb9riv2fArL2mjlUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=AqYeiVImQU6NMni8wWmk1/HXdy73WZqpxC8a+HhoEg4=;
	b=lcOzz380cVMth+fmf2RGChkhLn8K9WkmwYyFdxCW18/GegdDnWRQvRWViJtUc5B7Dz86
	 Hd7AIT5a0V8h67KO8StCmIUeJyk/LmLzG7KahXmTFnZtELZG9jdjZRWIwiRkIQ2bRtNrN
	 Wc4vj5IwQLpPJGWT92aJUlxtaQCCs3WnAE15cLk6lXXYBTGtoAP9dJ2GS4oideoJ9M9Vz
	 P1k78EraUmV1qFVvIfL1rWgC6hGD4E0NZvjCUoCVvfRV/R1RlN0B5EdAR2EoO3MRo8oiA
	 WjQ00SQyZLP6WkqE1w+B2ifelouVzNA0FEM3yR/Aiqns+nFAueRYEkUJg5+OI8b+DOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Y7d6w1Fs;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AAC606A687
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 17:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55AAC606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Y7d6w1Fs
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386ab9ab619so5736070eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 09:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796665181; x=1797269981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AqYeiVImQU6NMni8wWmk1/HXdy73WZqpxC8a+HhoEg4=;
        b=Y7d6w1Fs2vp7djBOyMmsIgl0EgnINJvWjdK97rdvUJ5YZrjmlvzt8P33Q4+R1TyMp+
         cnLLl/38MklXDAcYfw1r9P452iL8R6Lyb7dSs5aXT3HcKVVNUKkZpwEDDZ1rRwXhBNzx
         uGE8dwa0NIv2nYFcNxTwqHBDoxME+f4LU70KtGl1BqDPhJBBNQWUUhLubfKFHGbGSo6G
         E5Rvv1ts4qkzDYB8CkoL5FPgbltGgHF6LJ7/dvs51UgRIdLFuzrKJnn/4dbYdTk/CULP
         tCYiWznn/fYIOVFSJueZzLY5T/xnwUWIV0wTZXSudJq5CuNu+WpWVLdGnA2HbhgF5/bK
         fRCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665181; x=1797269981;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AqYeiVImQU6NMni8wWmk1/HXdy73WZqpxC8a+HhoEg4=;
        b=chr5rizBHnbLH9ckESwJAYCFCj2RKdpRxIONoxjnJZTw2GDWQN9ZOtpDipB1ij4gBc
         Zy4xKWq7TqcNYKHY+xd8W4NZs8L2Da4e78JUajHzlfRWHpMobWRaClvdzehd6UaaugbT
         Hc5dX9xDW5f4caZsSne5N5wAIbesL59e24120LQowhIHgEeZCU6tIW/sgmcUbYPmOJ2J
         LS9KG7ixt8xp+2aDdCw+t58X1EYf7ERax3tLChiOKfCGEQNMbDVP9VCJbAdLPRiooqGQ
         UNLYhk0lHylADvWbAvR56r2JytuAkCJn5nNgO106iwTO+MHXoDyqsxJ1mQO1ni3wFIUk
         oWhQ==
X-Forwarded-Encrypted: i=1; AL+hErEcZrLLBDnoExeCNlUeEA7FCw72/UOUcC2SWC2N/i2it3fDhokFWYMai3nD8a+Nz5OnEIo4/Yc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyc/IUP8nu3lJ38iH/g2KC9mfYSJCJmZSA8U4VlStyTRzelqcN
	jq9JqAVlkrzMnS8AWv8zMTpxYhaDwfMyi21gIIK1XIx2iXLccw1h2Ygjv1jbz3BFjAY=
X-Gm-Gg: AZFdTZd6JxlozHIdSNo8Iz82SLWPXzhghVHZc7zgLqhPVggRrQQfhO0TxAV/5BRFfIk
	iK3IszZskhMZ9tKGWoGxfHMlioxWLFGOwNREZvC/lNqeKyX4dvwHQep6BudrcAGFipVzo/MKE5U
	OkHazUJSB3ENkgB3MmAfYTDo0K7fnXmHWlQp9V6tAI/4xz2xNFML2y/no7j/fR0bB/LN/kgDfR7
	Uj9SnhxnL2m7AiLgfrkqYXkNQf3v7I/nOFP/NlLtujZXAWsX+OPs6euBPFyQSxg385WHKInmqCm
	w9WbmhrYDwCFOL+4hzG21dBIPHtkTpQLQ7DNusc+L/bjcsfGn6mZdL7Vx+fDGxFARB6tL+lHQ3/
	xT1zoyby3QUOsW2Z8e61afrknfDlcKrMj7CEaI68fCaHxIabh1Ee+B5oJHLrHqnQk/NY0Nv2GWS
	MvY36RZ31mbFn7aZ2MVgtSEGrEwZaO5YVzX5b6NWXtBIFglMmqBKksteHj2LljEoKU64dFJE2n7
	rCez/gVir3HUwNp2Uk3BgSoAXSFZ0u3cqaymqY+Kjkx7UBdCthO2UqmeWhzFp6riEvBaqmE0d+/
	+w/EKUmkF7BcUJlbkWRJpiBlLsLXV3dvP11OiKsNuyhqFOwg78Y7Yt6M6ZsbeaPjn7jA53kCrmY
	RxbbMqcr+V9yz2cJzm4kuxJ0+jeCncChHuhFydH9wV4LsBmPMMPqxyLxpThcAl1FS57+anF8=
X-Received: by 2002:a05:693c:8642:20b0:389:aca0:ed41 with SMTP id 5a478bee46e88-389aca0f164mr34251eec.27.1796665181376;
        Mon, 07 Dec 2026 09:39:41 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm48710880eec.19.2026.12.07.09.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:39:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Pavel Begunkov <asml.silence@gmail.com>, 
 Juanlu Herrero <juanlu@fastmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org, 
 stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Yedidya Feldblum <yfeldblum@meta.com>
In-Reply-To: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
Subject: Re: [PATCH] io_uring/zcrx: reclaim returned fallback buffers
 before ENOMEM
Message-Id: <179666518066.30850.9964889218308759448.b4-ty@b4>
Date: Mon, 07 Dec 2026 10:39:40 -0700
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Mon, 23 Nov 2026 10:07:04 -0800, Juanlu Herrero wrote:
> Copy fallback can return `-ENOMEM` with an empty freelist even when
> reusable buffers are queued in the refill ring.
> 
> Drain pending returns on an allocation miss and retry once. Drop
> `alloc_lock` before draining so buffer returns can acquire it.
> 
> 
> [...]

Applied, thanks!

[1/1] io_uring/zcrx: reclaim returned fallback buffers before ENOMEM
      commit: c0711eab8db5c462a6ffef5064fdeced3cbc39a0

Best regards,
-- 
Jens Axboe



