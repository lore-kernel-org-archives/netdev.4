Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797483480;
	b=f3F43funTlkrtaWuV6RCCakLB1dZTGAvKeW6LS31EZs7b0ErYYMiQlxfWN0A1/+HCBZ5
	 Mnv5V49Ngo8aYYxmbk5zn4RgqGpYzcNOkjImo/AxgD9gM6XfSHTF7FG0amq/TdIG3x8lV
	 GqeV1tSxAsk5u/UvNe69Uou01To4xZnIR7DPu7q2qDkVIWqtP5XLhLAN5bqDsgeJWdjwb
	 Y4nGo6QAv4yXaF/12kbt9JkkRwnGaNjNrhv8P8/45hNog2wnMXssD4mOi97ZudKKvcYsQ
	 9PMCx/UfAIL4WzGaNQPhEd6RM86pyXgWw/DZfFM+uUBkNkqDgb2TLFHrbswwxm5Pp0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=5bJrtNQwjGGY9tA1pe0TjDaY0K9Kjg797ItUOAq6qGk=;
	b=GsJ+uDhXLfdz88UZw+R0kWrTjUhPNMvQ+rziPu/7p46OQM9xXhSMgPYrp5T5lGP4vBEX
	 8bDR93lq4W1qwPso2m9FV4Buu5B0fTNDpnOUKbuQzZiUBZ/8DbRgzFeYsPmMcrkZgN5gy
	 47yCACb8vLp4gd3nnzGqvRwY7BTZ6ijSnDFPOaEhuqb3okLQN8ZvCa3TJ6nJUz9JpqlUP
	 AEY2vKrTCQE1bSMoy5Ons45ljVZdPKt36ki3WYtYjBQ+YpDtPywKdyz1SbNFf2bPdhmRy
	 ctlP5kphK7ZGjIkI/qvFkb371SAjBTxVHRkIepMCzQtTGQACXfTgJohBeQHVYDkkFUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20867606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20867606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-680a8ef2164so326579d50.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:57:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483469; cv=none;
        d=google.com; s=arc-20260327;
        b=BiRRfQ7UU6gkZtSW1yvx/HfUQ4VYeKJe8dS+nF0xx6HP4yV+bwuojEz1CigJ7ZGRde
         cZnnDjFf3dhhCxbny4TUhlGdo4JpkoU6O6d2aA3Pgxrv/Y9zGR40mhOzEDoYclpbBNiQ
         QgIK479F48tir5fzqhSHQG3BiAsjP70q/O1qRhjPuSCP2qiVsadpIbLkfb959MsH63Re
         BzJDIxCkhm6zeVVcKjSnzlx7O7gcnVCAoS4dFvPH/OvWC4ZLqCAedZEDYg7oScC43Am7
         im1XX6ESr0BJVIDnwowP4dJPj2K8GRvIj+40Q5dI75tQNDAbcnUGkZtbz/WiriyXiFVq
         uH/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=5bJrtNQwjGGY9tA1pe0TjDaY0K9Kjg797ItUOAq6qGk=;
        fh=pIaHe8uaQA0+kakIo+tSz40Cdg0DZ0PXZ01BqI/47AM=;
        b=YW6JcEGIHzMQyuZJd8R2J/wDMgnD+Ww9bKKpiG10azvNWhhI2fAaAeRt30hkHgnjz3
         UpEo+pzTxEprtiyVh2zzc65QRG74NxW18sObgqwZkP0cldI3Il9MiqN7eCUmhEqGA6iB
         DhHynu6UFqXFPJil+Q+EuKLRHaQ/aRhhYOwhQdDff5pBjf0In14JDkVE0mzOYaN4bate
         V/39tM7hM6q9whF8nTRv8G9rcsysMz3pt9Qn2ZyaFT+a/rWS9gKDPD7T/+RRv8nL5ewP
         O2kK/WPjId7jkl4qreAaLQs0J9KZRPAnttiSjb6GF2tafTCeiIf0sEsbxE3+IyKIy1qs
         BP4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797483469; x=1798088269; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5bJrtNQwjGGY9tA1pe0TjDaY0K9Kjg797ItUOAq6qGk=;
        b=U8VLni9/nEcJd3z5IcThUg0EyoHWgk8i4GL3ei4nzN/Ku3lnk7GOEuE7EGgHaPDcz1
         ATq/U8YrGwYc5Sq2BewBF48F2wQNrkIHY3ud07tzsU1E8CzYjS4tdNVZUjz+zivUyPUg
         /zbaMl+e9OwicDFckTTL9+ZTj+u5GoZb4gIr8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483469; x=1798088269;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5bJrtNQwjGGY9tA1pe0TjDaY0K9Kjg797ItUOAq6qGk=;
        b=qKNb/YazCPkRk1IxszGUZjfOmN9HwylDWi3w+Tpt9GtIkdJpmjxeBNcf9xoav/6OKW
         Mj9YCp7xMoXLMKBlS0QgEVMCBhQKWxbr+zyrFqCJSm6ZQQG71f3rA1wsb6KJ0QtJxHxR
         G8N1WV8C7OWaxfjyXFQZeo30TTo9GcbyA+Db7dTf3HDNbEIyYo8Qin8CejUFIq1ZsbqV
         I6XDRa9d5xH6txazJzrk+cO6xxF6dBFsDkofdqoTh2k4TjfpfTaI1TDZRLeA+bZUIrfg
         kdoNj83a6FvAPvGHxKMkleSh0BMQm5u9NfQHJFY5d1OkjH7P3iJgc02K0KmhCcg/9VcO
         X2Rw==
X-Gm-Message-State: AB4q+uHXPBUQ+lBMnyoM0FchCzaZEx6cWIrAfTXHxF3QyYq8TCeM/72b
	76GTW6U0DqzvTPZVjrW5Is7+90YYELQkltFBxwzqNsPSmx0txaauyrd7o/1fm5FoFeZUpFh19MH
	i3s+6S7hpUT6Hr8SPgxxZ8ZHRSPN5KeTlgLaklcB20A==
X-Gm-Gg: AZFdTZdhSxaf8Q5Za2J+3qc0U4Y56Ed0bu135ULgHLpjnPmLwGF1i5RdVMoo/np2S3W
	TkQ0ivWrie/5wlTA7hOnjWRAu4QcZ99odQzdQ9Eapz7AVAJ6BBubydSrtWJPCo7mQiKcnLohscD
	WZ0hevDdutB46XWAu6v4jAngWQa75ev+OF4r3EPC5EgK65+YZvppJE8bH4kfDHZ+Gb6nUbc0sQ1
	sdazPIprqtDYjVcRl/ARsFm17CT8yMV9WPmpzfQxQGvVC9vj1O51Nxz4qGbi/tp7Yi9QaC1V0gJ
	pqYmjBBWjpTp45ubBw2F8RW3sb+IeVUTiP72SdpVxjYZ2O3RaOwFru6/kfySwJmNf6CdMrnyed9
	jixGqC+uxac/Bt0i1IpB5kZTzfHNVGql+QRf7ZSIgAVdvK2xRTG7WZtknA1AFX17CACzEJMrw84
	Pagx0B4rpWN5uMEt1ihhChdaF/wbTenvqkPAYD/IW1iJnaLJDF/jPcb9sVv9AkarS9uqoNoMsrd
	skLPAYC9iB+9GjSqUNP5/gpmzHrRftS9yw2uzzKsEZ7qqpW71Gh+c0g9TPDouSuQw66TRza95we
	VCYm
X-Received: by 2002:a05:690e:d55:b0:67d:babd:b80c with SMTP id
 956f58d0204a3-680bd5aa98bmr221292d50.67.1797483466059; Wed, 16 Dec 2026
 20:57:46 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 23:57:45 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 20:57:39 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 16 Dec 2026 23:57:18 -0500
In-Reply-To: <179745038584.3136.12556123796969018497@kernel.org>
References: <20261215-tls-peek-rmem-v7-1-3d3de3e690c7@certik.com> <179745038584.3136.12556123796969018497@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Wed, 16 Dec 2026 23:57:45 -0500
X-Gm-Features: Aa3M54qeZZ29sewGMg2QftCIRiODG1yGNCoT_MiONc0tMsBgx9SXzL0kwjn1Ybk
Message-ID: <CAFaZ9eok+tTjs7oggcpxY+cRr2sKU6zhcryEtyS49tyR6OanzA@mail.gmail.com>
Subject: Re: [PATCH net v7] tls: charge decrypted records held on rx_list to
 the socket
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org, 
	sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, ncardwell@google.com, 
	kuniyu@google.com, vakul.garg@nxp.com, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, matttbe@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 19:46:25 +0000, Sashiko wrote:
> - [Medium] The patch adds tls_rx_window_stalled() in net/tls/tls_sw.c as
>   a private copy of the zero-window decision in __tcp_select_window()
> - [Medium] tls: tls_sw_recvmsg() checks window stall before flushing
>   backlog or rcvq

Thanks, both were right.

tls_rx_window_stalled() is gone in v9. tls_rx_rec_wait() now checks
TCP's current offered window after sk_flush_backlog() and
tls_strp_check_rcv(), so a record already queued locally wins. It no
longer copies or calls TCP's window selector. If TCP later advertises
a zero window while the reader waits, a TCP ULP callback wakes that
reader for a locked recheck.

v9: https://lore.kernel.org/r/20261217-tls-peek-rmem-v9-1-26f5a9307f28@certik.com

pw-bot: cr

Best,
Dickson
