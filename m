Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571460;
	b=25yY+0wm3UfUZJff0WZD6xr1e0juuS2oWddRhfXH0TMJwaZxWWAHYJJKIusPaqScpooI
	 cJQOpIv+dWMzzLKNqNMvYd6j+2TINsFRqdOy3NjESdtOnegqfaZNVfkLjsON9TJkR4b/A
	 TknqwqI2kSzSxAxFar2jxh3TtfyOaBXW9mAYRPKETWuPcSZgS4Fl4n2QwWbs/RUyIg3ut
	 SuKKmKjojQtknWcGyoYiuosatZlTkjPYmv1oE/yNDn/S+71QdwWgDZy80h6jf3heR1Lh/
	 vtaM+uzK9zVJEpLgjxeQSbfajQk7AWQ5fuwj22Q5PUiHxF26HqcJqKzjDoCh+d+Chow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VhorRGkG5nORXGhygGGyS7N+oIg/Rjrgzo7DYyqqFH8=;
	b=K0nUJu8eUEzoRIEmhnjmCVZJy5Yzc1l63bbNHdEV/TrqRuNKzjmTaUHNqtj4KWaW8r7s
	 EhffxjnQi4DWSEz+JvH0kAkjO+rxpnX8M4lZzeN73uNoo5POANG6pA5EPCt+z3Dz2AC3J
	 /ZnO9qpDtrF3gBACBGOljawQhQX6O2mxVcczab9USiGrSbIKKreQjh89nr7lYFcK///1l
	 sobyVHAMvT0vjx8Qbxp3DucWKfiG5pXa61hJ3gwp7IgCX/y1OBos7DNQIroUjIjm7Y5hm
	 tiYBuRsn0E6ktFqkdflqaxOPho6j2epQOIinWa7YyLn+OGFVULT171qRXYrkNGRGU1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItC1Tdn0;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66CB7606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 19:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66CB7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItC1Tdn0
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso3005778a91.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571460; x=1799176260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VhorRGkG5nORXGhygGGyS7N+oIg/Rjrgzo7DYyqqFH8=;
        b=ItC1Tdn0EzV0MGbFn1dxSlCt+BLuM4BjBI/8BSITu7OLLVFarEFChwjUufxXe5QRGA
         0hoLagLe08+ib78waHhV0D+jRBdX7zcspxpxCv/JJfNEm9kirwA2fCVQSQnvzfYBo8gp
         6f0Eq3KCT4exroBa+SdBQvFm7NgAKh8EalBnz9dlw9AnfLUkIIAf/t0IYbfHqyVkcr2I
         YKTS9Y8s0HgNbJDED3WwXDi3ZNOtnDRonJi/Wvfsx6ZaG16LYL0dGoPVawde0awBceQi
         5VmR+60TfqmrENtAqdL9YfdRlenDJ8nTpaDudLW/Tq6iFrx+6l3jcfjoo6XEaG6XF7cd
         e3nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571460; x=1799176260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VhorRGkG5nORXGhygGGyS7N+oIg/Rjrgzo7DYyqqFH8=;
        b=AEzeBlJzLfu7V4HURPHomfkwN9gRyHbPCDznc50z3QgziwpDjw0O3I7zGbRZnKRMwt
         b6IvYTmJgJ00WPTTZbqBg2qkV+DVNIAUtvRKvwLdVWd1TOpGNslHj1S5dYz5r7Ptzyw7
         G/8xhWYVdCflO8Fzmk4b+JJnjSVpIgZms6MIpVfIY4DoBLKev9q175mT/w4PSzVeNwDF
         VVYfl701ScUCtp17FqE1jSLQqHqBJn8P891rRAAoxq5jsK4i/33iN6e5OxEMoxEsK39j
         4A3qUWW8KDA5kMKEdZB56vH37HmK054o3womcN5cAkdnpx2ki2m15PQx73he1LRb1tq5
         u7lg==
X-Forwarded-Encrypted: i=1; AL+hErGEEZBeAlDjNO4AiOSYSzhGYg9pPwY5Y6Z0CYZKQhmN2pja5humkM5qkL81xa+VLquS4uItag4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJdFdQzAPb5B7j3g9MfhYKkZevX/cQpvwhVWegIiEVTRzG3CQQ
	wGsSDBYHP2Zw/RBXabK/jdQbqCJScfJ31+07S893lrm4EI+rXd0V9B+Y
X-Gm-Gg: AZFdTZcIhoe034tDsjpVdZWKCQL9wJtq20y80DABfCB1CUZNq3tQAQOGudVjrsnqRW9
	yYfqima88o322rNsSWG+UwQE3XJtAjMOg8ZPz5CuCuOnMnk4yslMve+kWjXysP0VuSRdxaZ0NUV
	+jSeKnLR9SHDf9qc7xSkR6Ie2UvaueOcYPD0Ole3XkEO9aN/RQRFc9SjpYNWRMkZpHilAs8IBHr
	Epoh7LP29h+nwOf+u5vJ3qI7X/cIlzq/Ms7yc3HRbUXpvt2SsT3gHJ9/ct6tcdpQj1IYacobA8R
	WhIMkXhUHFvw9qjuuUz0JrkaVRB4BMDbYipOPbB4r5p6FIukfw32ibbzpzqO5bGnniuDbhlsd0I
	cI7Gg7O80LLhEH8RWDIlEMHlnzUovBtIiLMUE47fKAbZC9IzwhsQevsKxvjbmiz5zuY5ACcpfrh
	ZVDFjDFWLSUrRTX28OyjMzdzs6zSwKrUt3SAg8GrL15Hl4SQGW2a+1zxRTlwDlcXU5mtb7nM+yr
	en9Eu2rsBmpob4P32wZRD0oIUFxLkpzgwGG175LYIo+7auD4q5SZPk1xp9AaCFRsMGJD9WzEI9Q
	6iwOHVGPJXKLQZ0JTTK8m+eQGxJi4PM6Pbv+5NM+uUYgWNMbytpGlNo1noSZJ/Ap
X-Received: by 2002:a17:90a:da8c:b0:3bc:5223:e97e with SMTP id 98e67ed59e1d1-3bc5223eb62mr7993503a91.43.1798571459658;
        Tue, 29 Dec 2026 11:10:59 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm31892802a91.2.2026.12.29.11.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:10:59 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Stanislav Fomichev <sdf.kernel@gmail.com>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2] xsk: don't expose the TX metadata address as a hardware timestamp
Date: Wed, 30 Dec 2026 04:10:51 +0900
Message-ID: <20261229191051.1081-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <azP9GAn53MBOpQiR@devvm16445.scu0.facebook.com>
References: <azP9GAn53MBOpQiR@devvm16445.scu0.facebook.com>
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

On 12/29, Stanislav Fomichev wrote:
> can we have a new destructor co cover that?
>
> xsk_destruct_skb_tx_stamp() {
> 	xsk_skb_complete_tx_timestamp
> 	xsk_destruct_skb
> }
>
> And then conditionally set it in xsk_skb_init_misc and that's it, no?

Yes, that works, and it is a lot smaller. Thanks. struct xsk_addrs stays as
it is and no bit is needed.

I would like to keep one small check from v2. destructor_arg loses the
lowest bit of an odd address, so the destructor would write the timestamp
one byte too low. Today it goes to the right place. In v3,
xsk_skb_destructor_set_addr() stores an odd address in struct xsk_addrs, as
on 32-bit. That is one more condition. If you prefer it without that, I'll
drop it.

I'll send v3 when 24 hours have passed since v2.

This reply was written with the help of an AI assistant (Claude).

Thanks,
Minjun
