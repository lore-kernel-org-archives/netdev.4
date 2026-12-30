Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798636167;
	b=mTUkIQy1pJdBdlzXaaK0nBQFHOXmmUIrzFFeqDZ75QMalElnya6loQWQ8rjspENsH2MT
	 7jydh7T5yYpyY5DwoEBjICMxejA85R0Em0k1OOUuAQsEEVcw2lYMWvEFKET/c+Hr6T87l
	 G31Tzzj/KObI+GM+cRRJU775um77dByiVRLFxsDp3tcnxNVagZ4gfasc4hqYDhE4fFjFz
	 95zSZWvhRk35vzRQumD5ST5lQM/b63My+AipoQM+PU9LFySleSxDvlSpSEsRo6NQUnqSW
	 vaLWWou8xDyvev9rIME/QBhNDp8xzYT1pclKpADPdA5HNepBIBVR+Leoa2/D67IOTpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7OnfUG6Fz8uTvDRBoAenGOPyRk/FMIanHqNZW7h5+gc=;
	b=leoAFBZwTOJDSYCLcouUUrcWvWppgSU+uaoba5rYCq6B3pSi8a8EqftD+Da64bG//fYQ
	 FjFDpdUxvIQKc6qAGNRiEqhMuucbmdexwctX7+DDxc5NtfBCFPd3LAiA89LcFiDb49Cma
	 3Ngtf1NsGHij9CFBfZhB3I5Z4z6OUSsAxZZ9WkkZGWtWIDbEJ8POqqjQrvA1k8JyDkwr+
	 vZTEMIEfo6tg2cYoTYDOJrDtEITXuWhqDBYEtJJrFMNAUHnInu1rhswVzmPsURKhzJGz2
	 1x6mqiPjTnWQnvvshdikyj6BKPFXyDuwYr5jiJN4WID5TAOFb4zncFBh5pTMhx8UFGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxS0oFyB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA75E606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA75E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxS0oFyB
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5a84b9acfaso164404466b.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 05:09:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798636165; cv=none;
        d=google.com; s=arc-20260327;
        b=avv8rlgKpt4vi3y0obJcVUwbzVE/CJ/w7ke4/oDSL9OzL+iZE2J7G2W5nf+od9GWeU
         a2xIvS+4MngAe/HpJU67sPN9TCPdynAw2DU4dw0evV0LSWF/4JHQil4vjx4kUQQ481HM
         2BeQl0MenEIpk/kfb3DoyeOwJi4081l8bUdLHM2zWSDnxXK/SdKAn/t327EJAcBz2yl0
         zbFbNMs4b1X6LHpZvFUgps273Z2i9ZIGwrL50WNZEV1Sjqiqepg4Cy3uvAI6CigNmgw+
         7sKbex3zGqKynVNU5+gjRBW5dgr+Cd2E8vYzs4hgh8AZep8obLHiws6XQpLD9iz8Va/A
         gulw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7OnfUG6Fz8uTvDRBoAenGOPyRk/FMIanHqNZW7h5+gc=;
        fh=1a0QgBufg/bYXWmx4Ce1SdnrX08UEbfFKEjndiCsuvg=;
        b=kJLWmOkR8AsZZVHq5tl+o45lvd23jFOf6mwTC6OgARZgD4o0DWFxqxh5KIeBx+JOnC
         +lPGOzF5fZZYx+fc4Wjye8cQnN4qZZWkJ7BOUz/mmZnhWsG0oHmqSUYf5++Vo2iCO//y
         v/L1cqvf3HDDiv56oTHXa2W3B4F5yDBF+4vYpbPYVVI6MKBeAM5Dpx4FcU3RKPU8+VQ8
         Bx6BC0AL9GYI7FppUaXcUnHPtJLeuAg0k6PHfrEq3mz1t/gDFlLHGKTxy1vgtqUNfvvg
         NiFGaIGvohel+0Y0VYGy0JQveoIZj2GMFy8PZsuVON6jrKPoCXQ0V1BDovCMXPNQxQYx
         yDSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636165; x=1799240965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7OnfUG6Fz8uTvDRBoAenGOPyRk/FMIanHqNZW7h5+gc=;
        b=uxS0oFyBCX+9yyDiOG3rDEmRA7+AoPFYUYx+ntT8+fm6yHjgxmwM5RBpc+BnC3KIEW
         HFqkGsYhryxRyDiqFaaPy/Wk9fRpWHQ/CCmms9xZFSFKY520ErQcfjXGZzYTlnL8dTaa
         SYs23YOhKhIqfqJf1jQzYV3DBHH1i05uPG9U/T6bJnNOgQP6hHo728MXUjmKVuJ0ExTW
         f9ZVeAu4txzlzfqGbOYYmuUaRw7RWuqrPx8CqeKeORnAWbSeB+cDlEZtHpYkSTVV2Y0f
         hyy6+/6l05fSzCdUfqhq+++a3bfOwc3MqR+dX7uMo8WtFkUVquh7DcmiuhPGXm9AYw+X
         RTFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636165; x=1799240965;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7OnfUG6Fz8uTvDRBoAenGOPyRk/FMIanHqNZW7h5+gc=;
        b=XKiiFS+fefURj9/WWRep4Iag1+nHmhpdoQCo8dA8yN+w5OPgxZ9t/02pCZ80NzdFjq
         zKilv25gKJFvcVFO/iJlHc4SbBR5Is1T5Rm+QqvF94NWxoTsCVV/5SWd2kh+cmt+QdTt
         oH1ePCGA9eecbuQ0XOAMcqqlFunwlfC5thm0P5APWreoi90CX3dSdbwxQkawadghZHTL
         52+mdblttXABk3BXF6NcXlQE2ezR6sbXB62zzP5G/jgcvvgYgh1GetikdmnMRCAzHa9x
         aWdL0UeaOExItzP3NQ5lfaYcBIKVABtNCElzGaF1wqQxRecbmuc7rPfc7dMTEfsaL/Xs
         FT9w==
X-Forwarded-Encrypted: i=1; AL+hErGd6bPs2Q8P/teciSB9HDGkTSc7ax8EcIN6EdnEK7tOHqk/X3c9z98y35kEmR7j6WKnYWOz6Vc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9x5wMWMtwaUEm9/Vv/4gISG0tSLlEqSUXpAKI5EB/x9M3sFAV
	I5ddWnuUu7nvsramYeh0snzU0gfK+jVdWX9IPYOTHd6/uYXz+hKzGMpq+tewTUmkc5Kq3MV6olc
	ty9U30TPIY5hXs+rO6tMwZpx1VR077k0FwBQijCp65A==
X-Gm-Gg: AZFdTZdckBDrLZAy2kSUy+d/a66A94A1TlbLE2M9JshsLvtBCWNRLxoOmQYC3f/aW9i
	nhripKOXHjg5nGS0LaMkGj4Z6xMkpP9OQfRSv2B8uHhhzFa4ELXPzgVbBtCOPTKjbG8FAP3zcNG
	P/K8idj0zXqr6Zslbrcgz9Jcm6w6/R8/22rqEont3jOlrbItQbKWjua91a3XfJ5lIyrQbuq00ib
	TN5zWZjr2XF2v0fLH7aJEKLyavutSEbTmfjd6oUTPDNa3YgxfvGXKZRsk9vax75k42NGZMwjVbz
	uf8s5JjtEv0TIu9ivdP/yrSlM239YazzD3aeWjjXzODSV1rxnMJI3wXcxuJ9K30c5c4HACTNbH6
	IsAEF5qqBGsqW6RJkMsALDupm97iklhoZnWfO1fmgM3BOZjPYWt7Fa5vlEFpcHohu0/qr5d1Ghh
	RtrzgocKDcnv3o108=
X-Received: by 2002:a17:907:3f09:b0:c55:8a3a:6410 with SMTP id
 a640c23a62f3a-c59ea804366mr1312632466b.12.1798636164976; Wed, 30 Dec 2026
 05:09:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229-realtek_jamtable-v1-1-e99fccc08780@gmail.com> <azTi_lDqMhdyNyaZ@analog.com>
In-Reply-To: <azTi_lDqMhdyNyaZ@analog.com>
From: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Date: Wed, 30 Dec 2026 10:09:12 -0300
X-Gm-Features: Aa3M54pFhv2uJgkmphdU9QnnTnHoIrUfOnD4hC0mLAkIq_qdMF4bXifRLAVF2rk
Message-ID: <CAJq09z4zGr4wR5X+2eDsUWRaW9cO=Ekvzs2rG1jr3mZX3MRO9g@mail.gmail.com>
Subject: Re: [PATCH net-next] net: dsa: realtek: rtl8365mb: decode jam table
 magic values
To: =?UTF-8?Q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
Cc: Linus Walleij <linusw@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> I know net-next is closed but you can add this on resend:
>
> Reviewed-by: Alvin =C5=A0ipraga <alvin.sipraga@analog.com>
>
> I was also thinking it might be nice to have these jam tables in their
> own file, so as not to pollute _main.c, but that'd require moving a lot
> of macros to a common header too, so probably a little too much
> churn... Just a thought.

Thanks, Alvin.

I actually tried splitting them out before. You end up with separate reg
and data files, which isn't terrible on its own, though registers end up
less compartmentalized by topic, and it causes constant rebase conflicts
while series are in flight. I'll revisit it once the current patchsets
settle.

Best regards,

Luiz
