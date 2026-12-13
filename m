Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797141968;
	b=CqZZq+QAdNSDwoz/3BFbI8M/SkE2JOuAktK0+3/5oFH1tREwgcmaK9upUzdBUGRCLwhz
	 1wdv3IBWTWkQsJBQD+s/ss4hF+6gGMxFcRzgL3O4WQ8gndd0lnJIyn0AJ2NRuIsJJgdpD
	 AatLzNAF9t+9TFH1pOwi6vyUw0LaARffo8PtCo3T3YZbtA9pSvCuEIG7eh/zJ0lxC3t+I
	 Jl1Bgu73XUgxQ8VIIhIKZ735rjNOszg8N21g1a4mfENM3aAuPJaS/DYSiaQccimQcGkJy
	 97Yw6VuR4iOf5nz7xI32FoURyLgLOuw9Msap5iTdqhVURZLgoOAMJJWhOtiLY5I6e0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=LqsyF0WsCseINBcPjDhyHTk1+Lkfpl36gy2aHSDBXgw=;
	b=AMuW3JCGhY6ocbYW0OuJ1QgYv4QtIsxPNPpSXJcOKQqt6Y6x54zzidYQ7Xv3/T8QeFRB
	 fx4gNVizfGRszAZ+OpUYv7NnoOyphXe3vEayH8IQskmAIWXX3kVZw97RTQ5iB8GlwkRLW
	 3F8ocZ9Us8CdVE4kDzztXUHosHO1ALDecM3KfyYlvoH3h3zV2Bi8LPI+B6VXN5776QHH/
	 NDJhYaUOTo16uTqrkbfNIFRObQDKKt6hz7iDqLD5AsP+5jZQmEKESf3Pui846RF586Rsb
	 0zm/7a2lNYrBJCwOLSun0jGiV3MfiEgife8DiaAm8uf6HqrBpqwolxPFOQLRJiiUSvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHGSJQxZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA80606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 06:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FA80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHGSJQxZ
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so2830664a12.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 22:06:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797141967; cv=none;
        d=google.com; s=arc-20260327;
        b=JBZxcM4EVWq4IclShY8OHKahbnpFZ4zNbEoAWV1FZ7E6WYfBLJP/5uPurIKB4KAsT3
         EBwOB6crEpYMLUxW5dxAJ1Ch+2JNUCNse/awlLPg5KTXn/5iM3m+mX7C3PyTcuZq0mn0
         56m9yococbjk9GMaVaKdKMwEZpZjigFUZtE0X5/0SOZmSxrOlvGSmbKht8Xnuozg1pkA
         b5hn+nwjC7Ko0U+hvHkP3Y4Im3AxrODe7tcTZwODLfElxvoQnYLzL5cK/1hnNlZ4wfpp
         A3zBWfD7uTOXgJownZ6DLhL2/c3QuUgG9yVDnXdEmp3XQlhs4wkZodORyg4SAk325Dnq
         t9ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=LqsyF0WsCseINBcPjDhyHTk1+Lkfpl36gy2aHSDBXgw=;
        fh=a5pJe7OyEprzL3rnMosnSuy0XB+vsYdv3X9HwPgR78Y=;
        b=q6d37etvXQPyrIi0CDVAZMRVuFeovUGdFmTw2O7i1buOcur5qtkjvJUE/LGLFtfIiI
         LmyAvBl0DseH/Gbe+kWOqasQeHYAzX804elDgMyHxKwhIbk1eapr4zuoryV3+JqygMHT
         qVtEmNOeC1hLUfeyLo+f1aqDO5xT1KRgxCQp8yRGpaZIyte4olzKw9IkD5WEPgAE4L2J
         Y+4rwePxkwdyV4PijBKbk4TdnRmPt5jInpwhYJ3VPpEr5r9BWNhASYVdqUrkcYQxT8tR
         HxZO1jGHP2OxfM5x1C0FalZSlbVyH+BdVRVaVCuLFB2GHCOgBnprfXiqCsm2Cl3FUjVb
         AH5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797141967; x=1797746767; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LqsyF0WsCseINBcPjDhyHTk1+Lkfpl36gy2aHSDBXgw=;
        b=fHGSJQxZ8YTFXPKWAuBXWgIuy6LDP3y9Dy3WWnh1M9t8bBEgGTd8qBj//wwzs64V8T
         qSWqra1kgAQvcbvOh64V78a1ktNdJD92NfbcYOZksN8lL9N9Cft3/TyIMqSfjtqq/h2c
         Xh/VcvGcbRv5A6Iqu4hOwRPREUkRTPXhaYJWv/IFTxbAVapnjqsQhTzJxrKbrqPbjWY2
         aXONg+X68+K0JshRNcKY1PZN+k3wu7QfUCLy51QrnEF3z8QFV/LFRE6NLYCO5I/QEcA4
         pqaYIItrhwvSDEzAgoMZD1ZUflkWRq45rs0+uZXjW+V0ddydvzJ1dZYmUHsawAF04zqm
         mHEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797141967; x=1797746767;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LqsyF0WsCseINBcPjDhyHTk1+Lkfpl36gy2aHSDBXgw=;
        b=b3H4Jh6QWz1E+vcWRfdvRKaesriC2q1WwLkVnnTHsRYmPzqphA7Xiu6m4ZX6kxH81O
         PalNJFYWMqmkMoPAZoZWpiB52Rcg4dRzXhK6lOC3T3T4UbgkmpQ1/OATPDOPyDP2VjiY
         dh7GN03MWsHVcQIgHmwPxarshq1oD0iT7DFEwqFNLwkLQpLZAUD5eWDmhAas5o9TZRLv
         Frl5Mf2w0HsAxDHCK29SJmCl50/aFb/VIO05TEhLMZvhHlPgJXKivrrJxn6zfQBCGAwS
         6eZyVTLGKeZ+AfWDRtWaZaJeXU1e2jpzHONlihqGgLQSk5pn/knFffh3JXT2u04kg3Ap
         daag==
X-Forwarded-Encrypted: i=1; AL+hErHcmIVVZrTLswE9ADfIb6NHqHYVT1gfxxwQRPLu798uy0zbYCnjoY0hceotJ/lHlqH3JaqHpRI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1aO2zrmmRj7+gNjvDNzeLIqBgWyqZJ6Mmsc6PHOA0wIXs9zPH
	QoGHymSrzdO90nH0KyPKb8zYnXffM5vzwyeq/CC/aRWloimD6ONopsuXBAeJ8L6O/fpFgafSmVT
	y3GnUWXIlRD+6rXzRH9+ygNt4t/eNur0=
X-Gm-Gg: AZFdTZeXFcHGwTedUP9t3qzMj9hwOeTEvzXYqQkZyIEOdZ2DLQPm8bGoMeYFYz5DXpY
	VH4yWciWO3sxhTdT7jyrcgeu89OKsNTToSxPiKkQIlYrOKjcxhF0bQz4g7o7IstlDhWM1404DgS
	27XJqVKWaLLRpns7uMO7WphRzwzPRiyzJuDTDC4eHIMr9wXpZMlOOygUR58tGOd6zv31pxWuDYp
	CXQXoCu+lMUSbTJz/7uT4NIszIzNyp2zrjHhBkUVFujuiPs4TXMVdVgPLzlRGnsEhmzQhR07NZW
	3JwMtjfMOkIwtYKHnwVWGIFN8EZjgd1i/l2GBuDK8bFH3e8apl9clpcVnR1Hj5u6dMOjTUN+rJO
	1e2gtEZas8EnZynDW/AGgXXh57je+p5zLNeOaSg==
X-Received: by 2002:a05:6402:ce51:20b0:6b5:e088:eb92 with SMTP id
 4fb4d7f45d1cf-6c36ce33006mr894514a12.34.1797141966601; Sat, 12 Dec 2026
 22:06:06 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-kbug-l1941-v1-1-95ef3442ce5e@gmail.com> <179713561370.3136.13689931850378119972@kernel.org>
In-Reply-To: <179713561370.3136.13689931850378119972@kernel.org>
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Date: Sun, 13 Dec 2026 13:05:55 +0700
X-Gm-Features: Aa3M54q1ZAtRq7IfH5w6r1lWQ1uLihA6SPzmLk0RFwv5aT_poqc_GNMGZCqGvOw
Message-ID: <CABjBT5VRd_ML22eQTw=Mvzo-yTC-OUx-Lx93cc_UAK-g_EsaLA@mail.gmail.com>
Subject: Re: [PATCH net] net: pktgen: fix overflow of pps and IMIX bps in show_results()
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	stephen@networkplumber.org, richardsonnick@google.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 13 Dec 2026 04:20:13 +0000, netdev-bot+sashiko@kernel.org wrote:
> So writing clear_counters to /proc/net/pktgen/<dev> now also resets the
> imix_size_counts that pktgen_if_show() prints.
>
> That is probably what users expect from the command. Could the changelog
> mention this user-visible change as well?

Yes, that's intended. clear_counters now resets imix_size_counts
with the other counters. I can mention it in the changelog if the
patch needs a respin.

> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch.
> Since these lines are being rewritten anyway: what happens if
> ktime_to_ns(elapsed) is 0 here?

A divide error, same as before the patch. div64_u64() also faults
on a zero divisor. That needs a clock coarse enough for two ktime_get()
calls to return the same time. This is a different bug from the
overflow, so I would keep it out of this patch.

> The commit message's claim that "the quotient is bounded by the real
> rate of the run" also seems to assume elapsed > 0.

Right. That sentence is about the divide error on quotient overflow,
which is new with mul_u64_u64_div_u64() on x86-64. It is not about a
zero divisor.

> [Severity: Medium]
> Can bps * 8 still overflow here? It is computed in 64 bits before
> mul_u64_u64_div_u64() sees it, and so is the entry->size *
> entry->count_so_far sum above it.

Only after 2^61 bytes in one run. With sizes that pktgen can send,
that is about six years at 100 Gb/s.

> For example, an IMIX size of 8589934656 (2 * 2^32 + 64) builds 64-byte
> packets but credits about 8.6 GB to each one. bps * 8 wraps once the sum
> passes 2^61.

In that case the printed rate is wrong from the first packet, long
before anything wraps, because the size counted is not the size
sent. That is because get_imix_entries() has had no upper limit on
the size since commit 52a62f8603f9 ("pktgen: Parse internet mix
(imix) input"). Without this patch the same input wraps even sooner.
A size limit there is a separate change, so I would not add it to
this patch.

> Would folding the 8 into the multiplier avoid computing bps * 8?

It would move the limit from 2^61 to 2^64 bytes, where the sum
itself wraps. No real run gets near either, so I left v1 as it is.
I can fold it in if you prefer a v2.

Anh
