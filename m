Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462519;
	b=nIECxwYb18HSIAaGaAJaHFW7+hCpB9p3lKZn169ZsFlCFjvzp+xlU4UJKKFRp6OsUa5v
	 uHYrWZz3N9VwBEaB/2dDuW65EiJQIrO2MHetjNS7OflUWv57i3AEb3TGAN+HdSfrDqAVO
	 mijn5eJByK+OKiw6QYADn2co07K6O6MW/TZawYkYYc+OI7Ky9iDj7eTwpepBqMz7Cvo7L
	 CF8nDnxUecNxDVy4qHOdy7r8eUU3O48jIQ+Ydcf1CUCoEOt25050sbxTkd9j4UKEuKrfQ
	 P8e6ct9yrHc4URR+XBguKU0hZpm4qhq7VpLXQy3lFIbMd/KBx8D+zXSWTdX9ijsfBag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=T1sy1MTWHRvRX8lWQkcmr7R78jNomi5A4se4RckCUSI=;
	b=x33fCFt6QxhopfgK+bCyHVDTbPSS1vH+ByCv3Nlz5K5U4zgFdz4vBaBPUmq1ZQZ1vkvJ
	 0qjLRsjvIO5Z86c3+5P/ofEmuqlCb/xOqlv8j5HffvlSWj+vovXKJEHVWF2PG3E4/heVO
	 n4iwsEE4lGCf1ZaV9s291IhaBfC1msgC4WlcKk1gn92U8bhztuoO9mKPUj3jDQcojZVel
	 gDazY6VpIEKifTSMty8DA6vgQFUb+FO/Ksy99Vz9UbQw+9J+m8z9jIhWvcHLVHGCKSXpH
	 yf3qTVlufJ2Au+Q3MjV4naR7wGWj+KMUxXWjh51ugV4Bu1mAc40TWfB26+tINQiLGNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fyTppHkv;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962A0606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962A0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fyTppHkv
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f26dd2165so52705385a.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797462517; x=1798067317; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1sy1MTWHRvRX8lWQkcmr7R78jNomi5A4se4RckCUSI=;
        b=fyTppHkvEaeEC6U7LyrA5duEK2VyJ1eQa0fixarWn/gCTZFD0k+rH5IFfiDWfiIJBA
         rjbJhYjnivtTFA+hDLI7ipuGYbbiY+rwonTPbz2MR1l48mqB1z9KIBTpGr4zBD4fGd/Q
         AGuT9PeyiFnJVDz/ll82qUqnQkVx+/vDqpXKH1VOZDJtOCNpoTFke+yGYZd63NtulK1Y
         BAFQRQUIiTa/6+duv8qpkV/LdWqxe1l0r3TMnnffJxsnq0S69GD8r1X+uMf6ulO2j4Mf
         K6uCq97eUatXTwaQYVgXtHIp7rV8gmq21Ap1NBCpB9b/zLrhs1rzyt954KlTTrQDl6WR
         SLkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462517; x=1798067317;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T1sy1MTWHRvRX8lWQkcmr7R78jNomi5A4se4RckCUSI=;
        b=q+92OjcCcLdWYLB9ev1IN6oRrC9/J8U7xeBp85v9j3IX60oXsOUjGBh2r5Svkte07w
         WXqHSHj7h5Mhj5Adk7BUHGxJssB2NJaRWjmrQT+YWdSa3BxWxZ3bIc5oPxC0eSGEZ+k/
         16h4ipG9qNcEGBMN6ey/jXdMRfqlTfs+9pvaGugoHRMPgevj30Ra0D2K+qUuLNFDh1Mw
         NGUaLfcq4dHv6jGepT/HqT3njLpCNMommrq7oSwsZHjQJiU9laCpfvYAIISpEy06L6+t
         rZAp9G/N24zrbXmTIqxn+8y2dHOKnFgWvq6LnV7Ux5FQH064mkta//TtAkVhTS8ziT8y
         zGug==
X-Forwarded-Encrypted: i=1; AL+hErE2IN/uts+T109Jl1qGeU7rSZFJRpp8hpAgPnsYM4ax2clh+ruveIeKTo9c34QK2bHUV/MuVkE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHe5qGX8+Mgu3K9RpaJ19iWFrmNEo0z0vPVskWoVEn9w6tgH3Hc
	ZlpyOEIqNDbIoViXlsUQPKQLqWPsGlqQkl+62PjYO8N1jTNJTwW3ggiBPVUeRtQM1LEy2zNvjPJ
	9LKangDGjoQ==
X-Received: from qkjs2.prod.google.com ([2002:a05:620a:1202:b0:94c:a27:a657])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4556:b0:94c:8eb6:d52d
 with SMTP id af79cd13be357-94d7fc5ebe4mr682181285a.14.1797462517051; Wed, 16
 Dec 2026 15:08:37 -0800 (PST)
Date: Wed, 16 Dec 2026 18:08:36 -0500
In-Reply-To: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
Message-ID: <willemb.1fbaf954e4970@google.com>
Subject: Re: [PATCH net-next v2 0/2] net: qrtr: tun: honor IOCB_NOWAIT
From: Willem de Bruijn <willemb@google.com>
To: Jens Axboe <axboe@kernel.dk>, Manivannan Sadhasivam <mani@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Jens Axboe wrote:
> Hi,
> 
> This makes the qrtr tun file usable for nonblocking IO that is asked
> for per call, which is what io_uring and RWF_NOWAIT do, rather than
> only with O_NONBLOCK set on the file.
> 
> Patch 1 is a fix for an existing problem, poll never reports the file
> as writable even though a write never waits. Patch 2 honors IOCB_NOWAIT
> for a read, and sets FMODE_NOWAIT.
> 
> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> ---
> Changes in v2:
> - Add patch 1, report the file as writable in poll
> - Note in the commit message that FMODE_NOWAIT covers writes as well,
>   and why nothing is needed there (Sashiko)
> - Link to v1: https://patch.msgid.link/20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk

Patch 2 from v1 was already applied. Please resend patch 1 on its own.

pw-bot: cr
