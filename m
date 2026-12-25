Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193431;
	b=qXZHj1rmSvXJWyG8r+FafV5iH3CfnJZxfiefuRruRGg2iYU5WVVkjwnrY+gWQLVE9QeJ
	 AhIznOfBnbXLbjCO6AzO0XZMmLerIJDefhUgOYK9nT6h0jzENfjrb99hn3Tg2It+e9FDa
	 QkD6uPBqYeVVZJ4Lac/qngo2N/Ug5EcoX8aQgHcWt0bQsHX0vFVIb3vz7izqrve7s62CB
	 dTKgDu3NLE9cr03fZdCeE+GVCwPxnCk7/2OBQqWwYfHARY+KhzRGkM+i79RaY2k90vjZM
	 inPF1NcPOCBxznsjmWLjZeUiJPcMPDUTTHr2pcm1YjL6SaEMUJfZCrAzahdEa6UdR6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1le3lstdvdacRTHoyTTPgsAQbrKCwAxRNNtgi5zuzFg=;
	b=qakURSOI272df9sbFlNxbQoelsd1n/mtzjSalmtgCCnNQD358yvCBrOT3w9ZodA72hY+
	 tcRMZqxqFR8AtmF8klAG25ePhi/X5bwGeqN5FC1Giz0SYqFEcxsOuq/G7ZubOLbp4vJs3
	 7dhM0Oj7UhhWvENWZSi1lDk5/KqUOvEEh5qvbagjmdaslywBlV/6+fjpi0UzThbtBx29B
	 Kaf/f4Njg3lwDObmPTe8FVvG2hSbaXm6+3EA1z36IJ9mNGAjjIjyfBnGD44qIG1H8Bqg3
	 nqwOEKl7mOVIWgn7QX+J4DUEk+bcOPbVVZuvs8mBLOzP2m10ta2KzrTIKBxj7OnN9Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajrn69f2;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE6E606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajrn69f2
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa699ce1cso5820222eec.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798193430; x=1798798230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1le3lstdvdacRTHoyTTPgsAQbrKCwAxRNNtgi5zuzFg=;
        b=ajrn69f29H90Fw9EVLKkzTopENMliIUEj2FN2AnuoCEu+htfNISQD7+LRSve+SY/tn
         81nXR/lhAJI8qHcauJYpVKUILk5g+0FlcE4/P9/eYuM2Jj6KZ9vWHILCIxYsUJGV5ddB
         zNtTnUlIB4SHb2YAnoGlCKbg21bpHFHgP7a3MHwDwC1ol/3atFA6OZp3ko5GJJa7aZvo
         1/b5onLWM8AoCnFwSQctsoePgKFzYEg1vz1OhB3YUeHIQ9EjTQJR/5vCCxoKd2SzSsZn
         fZAHDp9sKugFFIqTGInHab3TxKapTyYcPWKWbtZ1UY0xp4li5dxjc6j9G41T04I6RFtJ
         952Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798193430; x=1798798230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1le3lstdvdacRTHoyTTPgsAQbrKCwAxRNNtgi5zuzFg=;
        b=byMRu6rO9+EuuaRPd0AhzAnQKa5is2L2lpHiRJuCHNqtQBVOMUy1VRJCgtEaSuenWL
         Qr4AlcKPomB9sex7oJBifRkGBkACAemjZv04k/DI6BIofvk6lZIguqlu5XsTzDs5mP1d
         JNfenWwzIH6Dz1XA7R/9bSeLN2YKfsUwD93E7sOvnbHoG0OhwJsxXd1TpOqGfQ2s2CTa
         5MLl3C7oZlr4mbBlhJlNnUlqwdawyz3mURPG20jjW//BR+DepbRVPQdxJMSpvz82tzj5
         Nr4mr+4eowcNJntyT29YwADvT1PtFCKjELj9qkpHc1upE8tQEMG2eotERWpG8IxRrPhz
         PYAw==
X-Forwarded-Encrypted: i=1; AL+hErHkTv2/EenXV83x/ZtAcTIh4nA5yDIc39NCKcEFPYc/ENOxh4t4zYAMuc+95Hz4tyo3bx7v9CE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWyXxsvSc1vm02qgjMyguYAqggcpKqmNp/1eSlFrRCKUyFSVox
	zl6cfOsaAdLae+nnUh2x+WIUmaaxke8W4X9XtgA+d9AZ0iKVjK7WoJS0
X-Gm-Gg: AZFdTZfEG9i3D1ty/3kKhOkqeY2cbCrS43W/74MSYZmM0LS3CYzqH9/7VkoolPgEUgq
	MeU/9+6ZGFyepzOOKNo5PMDPuZzeAUcUBsk2ei5nvh/zN0ly1Lb0CCU9jZea2XGKkH5ECRZmwDG
	GXKMyuy5QnAFJ+8DcO2mY9qOOFXEW4F9dKD+jmDwtUFINhtseXC0U/547UtE/LIHFfExoDALQAQ
	sRiDOdCA9MXuVWLjZ4M19XS8yHpjPqBYggN9TNl8NRDEWM0gLs5Di3kGRfZnenCkTWH/2yKC/7c
	QBzRZLhZSsPbnm4cXmLknIR6rYnxHhLemuXnTPWqBpqU5Omsi8Y3KLqR7E+ZJS/onmXWL4MfWe6
	KqOda2MBHaPkoLYxoZHlwLYxwCTP6UiSKEt9kbBrcRobOXA6UZ3Eeg0jRy50SLlfDV+1YuGQvoZ
	lS3PdHocoGG0W/FDNzzCLsYdQzTPrnEjmDDc4Sz7u3GVO59bC0peDAJntn7P/h58Fher+53HuDv
	WSvk1YaYiePppSVyMzrE/uqsv8TBTiFJ76kmd9p7HhyAD76pdAcCrYcZ3Fia7vp8Bv2O6gVpZzT
	kp0kXl/BZbYNdwflmvG6exqLfaCULIpmgj7cZR37zqI2agKMMvLkP5hXD69SDcg1qea6WQBL7sS
	6R09A/KD/
X-Received: by 2002:a05:7300:2d07:b0:38d:1698:8bd7 with SMTP id 5a478bee46e88-38d16989053mr9530883eec.23.1798193429633;
        Fri, 25 Dec 2026 02:10:29 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm31624827eec.0.2026.12.25.02.10.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:10:29 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH net 1/2] net/sched: sch_htb: avoid signed deficit underflow in htb_dequeue_tree()
Date: Fri, 25 Dec 2026 10:10:03 +0000
Message-ID: <20261225101003.286565-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220183654.419829-2-jbt24@mails.tsinghua.edu.cn>
References: <20261220183654.419829-2-jbt24@mails.tsinghua.edu.cn>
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

On Sun, Dec 20, 2026 at 06:36:54PM +0800, Baiting Jiang wrote:
> htb_dequeue_tree() first dequeues a packet on a leaf class's turn
> without checking the signed int cl->leaf.deficit[level], then subtracts
> qdisc_pkt_len(skb) from it. If the deficit is negative, it adds
> cl->quantum once and rotates to the next class. As a result, if packets
> larger than cl->quantum keep arriving, deficit drops monotonically until
> it underflows INT_MIN and wraps to a large positive value near INT_MAX.

I independently reproduced this on linux-next 20261211 (arm64 QEMU, no
KASAN, minimal config: NET_SCHED, NET_SCH_HTB, NET_CLS_U32, USER_NS,
NET_NS) and confirmed both the underflow and the fix, as a user in a
user and net namespace, on a dummy device:

  htb default 9, class 1:1 (parent), 1:2 (default quantum, ~1000
  bytes), 1:3 (quantum 200000), u32 filters splitting traffic to 1:2
  and 1:3 by destination.

  1. Flood 45000 64000-byte pings at 1:2's destination while 1:1 has
     an effectively unlimited rate, so 1:2's deficit is driven
     negative every packet (~63000 bytes short of quantum each round)
     for enough rounds to wrap a 32-bit signed int.
  2. Lower 1:1 to 500kbit, then flood both destinations for 3 seconds
     and compare how many packets each class dequeues.

Unpatched, class 1:3 (the properly-configured one) is starved despite
its much larger quantum:

               final-burst packets      backlog left
  1:2 (buggy)        ~180                   4
  1:3 (good)            3                   4 (stuck, never served)

As a control, repeating step 1 with only 20000 packets (not enough to
wrap INT_MIN) gives normal sharing instead, which is what points to the
wrap and not some other cause:

  1:2    4
  1:3  121                0

With this patch applied, the same 45000-packet run no longer starves
1:3:

  1:2 (buggy)        ~45007 total           4
  1:3 (good)            179                  2

which is back in the same range as the unwrapped control. I did not
verify the clamp at the exact INT_MIN boundary, and I have not looked
at 2/2 of this series (quantum > INT_MAX going negative) closely enough
to review it.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>
