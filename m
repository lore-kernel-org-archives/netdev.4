Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798512373;
	b=ShXpJjKfGLErzthiEJ+HI3zKYvy1L4paf3ruldTO86WjtCYl/JmBsG3BtM0hfmaftbbd
	 XSDAF1bblslMu/K9U2vFMt0hXEqpCuQZxRQBy0vQck+XF1BOK+O7EjLuOotJK4B9JwH9p
	 9Co34RY+0X20rzqDWBOuWrSyQOdSbLJPyrkRxQTB2Rzkna+ZMJ+lUQm8PWwna0LUKPZfV
	 v2MLlx/gGGb+3YsvRJIfGQvv/2IpyRJULu1LJB6+jrhH68O8lV6tMe2SCzEtX3PFniM72
	 XeG0ZhgevmazM+1ZLqBwLIYT6s1N2or4hWsft7pY/qTzupHEZZferJAUc6biq5o1o3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fGfO2Tq3zlg+Jz/4DlsiecruCA3I0AsIBbpMA6/dNrA=;
	b=nYCQPSGSA9EqIOHjTQTAzL2JaxUKqfNEzWOxpNvw1/rr0grKVBjLM+H/t8NNEuimTXdW
	 Z5YaTFY5BD4B+NeWXnfocw+7fu7nXUC4p8CwJ/aU8QL31lqV+VDAqDROdJhttDk0XeCxO
	 UK7eKMOD2Kb6lGFBLwlTMnyJqQWKCX6s+XRSVYgxtBxDngLTPxVBzXeTWvrYgQuN5fANO
	 vxgafzeupvmQB0blxPVffeGgLyi/dN5I1fk4QE3bto1ddMkio1PGzDeyMS7jnAQZR0nTv
	 ufxbR7QbKPaO0rUMso76NJB5axMenT0vVUv2azX8KOJkS8K7xgv4LFegihPx/sLXDuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUppDBtQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB090606A683
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 02:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB090606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUppDBtQ
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56078cd1033so89290751cf.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 18:46:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798512372; cv=none;
        d=google.com; s=arc-20260327;
        b=Rx3ToS9Y59vh0dfuhJ/Nil2bKhblx5hkkHzQXt8EucsloAu+jdTnVZrOeUJQ3hRCVZ
         Fx4TWGaMPEXLz1asQI8bXgGA1ZWPNowrIREMfodtvsnyPv5EZOzcBcaZ+/QCZPtvddO5
         43QLEjpV0ID/7Xg9bOcNN0BHdTlQSGpA/p1OtiNUGzhioqAhMLnej9kHXr7RI22w9P2/
         vlLUy0G0rqla9CyGoIZjbMEC/QT7t+C31yTfW1hH0WFsUbPjflFLJgLUaP6Bob1rGNN9
         tLOm6E7+femsFU3v5W3mi3A5hq9bVCcS5JETcoqQH/3Jz23+x93O2m0ZvwJQJBF9b1u2
         v4Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fGfO2Tq3zlg+Jz/4DlsiecruCA3I0AsIBbpMA6/dNrA=;
        fh=2esaeWDp6qpWArrE1VaC/KtNiB23JYJMaznYc+ecMSk=;
        b=cYplmXEt0DV/fdDlKpqS0mqe1F2ffghQj7W7TsDT0wlyVp3CW84Lo+D534GMxHAy7X
         szD7Qm99L8ZQQ93WQmIHtDTSibZ71f+Y5Zy0aTrLu5ohw6PKu8g/ihht7gMgwzpojg3O
         fV7fzLd1DwSrfIBgU0bkF9P8lUp+1k78RmXb/dBP75zBaDK81JPPJ7RFeswoOEFQVP3O
         xs2djkSV2b1yXznpJldXIMKR/Y7ZI9eAOoozVZMvnmMCx5fmsXlD4T2NTKoljxkyxHHI
         mw+yz7VfX3cZjPNdFNx2tQ0K9IDajSRm+MRQVZFENhFGVfwaEinJmrHlib7jssc80Q8Q
         PVUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798512372; x=1799117172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fGfO2Tq3zlg+Jz/4DlsiecruCA3I0AsIBbpMA6/dNrA=;
        b=cUppDBtQ+BZ+b8H6FFzlBN1QMFZ8BMo7N7ti1U1fRkwMUPmmVgu2vWJXyRzHnAwcjX
         XHnbNkyOz1dT1nUqHG8CS2sYWTE+1iPNgDW11rF8OasJnktzSdiGNYxzoiB9QSZE9IKX
         3jG9sABIegFvMY6w1iwdElqgNeaAS6sYL4yJUg+CoWCjQJ8CizGPZ62V7/Fqo9CIsuPS
         wUUYQx5GGYVzSlcqs79qq166LDCH5JrPaDvhCR/hflY9AAEbimLApLR2qeRSBxEqK9tv
         pl6PFiHaHmRfTb6rzrIe0AxWJtlGqaOiHtRPxfVBYnxBJ2ADhf3G7aWyloHKcZKiysLg
         S6/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512372; x=1799117172;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fGfO2Tq3zlg+Jz/4DlsiecruCA3I0AsIBbpMA6/dNrA=;
        b=WLQotNTXFqNOO2w2IWoT8mKRwEOX7F6mLQB/y++kD+VPGC17eCtrqJ37qhb77K8k5R
         1i/S1ox/jisYR/DXvymFvqXBI0t+uxlVVI/l5DBO03snm/zkOli19lUBp0ohazSbJjxE
         1tnH0xa6ZqeS2PDy9+HIZN6NNGLSOwwEbDvg6TKMLQAQQAKrskfPQK9dfCodJf3uk01H
         +el1t4HHwF2f2nsisCkPKHYJM3qpI7Rdc68ewuV9TBRUmKODkQ8w823yHUTCqT3uno1d
         xEIbnpgrsVnulgu2ZRlzAC/r1tWbeiA6Y7DgA4wJxfli2RR13v816zmvccrshWFJ1F0P
         qIbg==
X-Gm-Message-State: AB4q+uG4p3iOl8/wRn4n8Kct3JfC1zdtES77tDOAuM0Oi5M5KKhyeR5i
	MRW2hRadIGI+Q74fN2Cb53JOONDVmqXg+y+UbNgQbdFjui2+kdg5nt0sIDHskr6yNw9QPQCD496
	9VYCDc4MemtoIHpdZk3GDgkK9V56aAfU=
X-Gm-Gg: AZFdTZdrerUvxNaIsjxNCXKtehwLpqAu5MmcKx1qoWSOZUrHY+WznlbxE/T7J50I7X7
	9n223VZf1aLQLrQa1vpMaH7PrpRxHf30vvVjT0u2UL4wCjoqKJ1XsrEV0FJUzihVh/itmL0rr5q
	gXM5hkQsttmXWhjA3JRrRxkbmLSmotUxYblhW3lFUISLqAGlsTgYvENWRL6BOqaRksfz+hHleKm
	y5cr4hPZwTmLuBeUXAQQ3b/IDpQ5lGDFhbH8Wiz3ZiQSC1iump3YSHUcnFH+pBZzwZbbFbWH1e7
	QYHipavhcmAytMZapv+Uz7fON49gmRGtSeKS9A2yRnHqFPKHXjd2TRVIbglkH18ZvDTn+sxtvrc
	MBoc1/itIUMSr9cQsTnrNVZqBHx1olUlfqGAdSoRArit/ea0eyfczEXt6ThRqU8HZd7t0YMv2oA
	9A3KMf7Woru6c6x57cueQyurz8620aA0hQ8uFfOmnDRSWMZ8QFWrJxTmICyNeeLI7RUDoqiGsBa
	hx6+hrENtiZ3Ttcb/1E/AmQwa4L5PgoAKUEtf0=
X-Received: by 2002:a05:622a:506:b0:560:796f:52e1 with SMTP id
 d75a77b69052e-5608f48d9f3mr388543271cf.52.1798512371798; Mon, 28 Dec 2026
 18:46:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228221204.3204097-1-valentin@devling.xyz> <20261228221204.3204097-3-valentin@devling.xyz>
In-Reply-To: <20261228221204.3204097-3-valentin@devling.xyz>
From: Austin Schuh <austin.linux@gmail.com>
Date: Mon, 28 Dec 2026 18:46:00 -0800
X-Gm-Features: Aa3M54rs0ilxhM3LGrpW2KYJuZln95cR3f9DVfBl3HLQNg0Vqul9N-pQqlPvznI
Message-ID: <CABsbf=EDTo5uoFqOvxVd_gVRpQGMgJgMbDVXkxUP6oMUS93Zmw@mail.gmail.com>
Subject: Re: [PATCH net 2/3] sctp: do not queue a partial delivery event on a
 closed socket
To: "Valentin D'Emmanuele" <valentin@devling.xyz>
Cc: netdev@vger.kernel.org, linux-sctp@vger.kernel.org, 
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Xin Long <lucien.xin@gmail.com>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 2:12=E2=80=AFPM Valentin D'Emmanuele
<valentin@devling.xyz> wrote:
>
> When an association fails during partial delivery, the abort_pd()
> functions queue SCTP_PARTIAL_DELIVERY_ABORTED even on a closed socket.
> Nobody reads it. It holds a reference on the association, and that one on
> the socket, so neither is ever freed, and the port stays in use.
>
> Only programs that subscribed to SCTP_PARTIAL_DELIVERY_EVENT are affected=
,
> which is off by default.
>
> Do not queue it on a closed socket, like sctp_ulpq_tail_event() with the
> other events.

Thanks!  I was gearing up to write something similar, glad to see this seri=
es.

Tested-by: Austin Schuh <austin.linux@gmail.com>
