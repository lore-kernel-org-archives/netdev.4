Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796939151;
	b=YCOpHYq8g7hPc5FOlI8O7VUNyA5PXCS4Y1KodhTby+z/YDJi8HoZ1qHstbKo5pxmTL7A
	 oGAcPXYm3FSTNfMlsM0/KAgkx4/pDB1CTBB+LpL6cnLAS7I7Q3EXV1890cnqp/rEdss6p
	 TNIWubfwjM0kpFU+UzxgAtwFhQh5J+d1PsT6lupf7R9iswamRo05QqWb4xFEtNyO9O7EX
	 1M0btKAtJs3+mukmQP9PwLbTctFmY2v+f1TCFcyTmX673eNCfBNy4eldJ5oqFHDHXmdYG
	 sVYrncwn9hQMKHkJCevYPSEPr//gfoPQfBetAyRbuIuXeVeE6I9ZaTNfWA7FvghGXeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cri7NC6x0Mzy8VWqANddIH7dp+Rk1loyKLGdCGj26fk=;
	b=Ch1BvHZj8LOY9btTkq+ToiJETjDeQg0cnlBvKJ66y1U9Ne8e7gfeYt+OlA9KDdBOWube
	 ApIA8xnhaEPXEbO5h2H5VkkTJ1AwJxe/k5GfjR3Bp0yFrfNN4Jic4j6jTO3mTM2adVnEj
	 L2s1n5H7j4nSsbLvm/XHMmzVufZ7CUcGjbmYsEys4O1gYjOTXdueHEDgr5cRa8DPivy4p
	 CoRqwXNI0VvzeDjx/vkpKft3qqcYJVU48uJ6Rqn7jVKk7NQ8cUZ5UYH2i8SS/vvKKukuD
	 wjYfI8wDrFlQMu5h4poTl5hXWMceCoW3Wa2vzESIx0nDJaII616U9McEWVhfsajK5hA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lAA1KuHC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AC7606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7AC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lAA1KuHC
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so4024a12.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:45:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796939149; cv=none;
        d=google.com; s=arc-20260327;
        b=OTRaMgkrwpXj0bJt1te8hngkeSux9WEean9AdxqKqZKXv5y6GA/7TJPC4IpmccdQbb
         5pLqlaS9zG9TyrBGZ/jx+rSuy+qLkS82wg9JWUf/4Gy/YjtNZkaOQ1THp288FKuYZFEF
         d/OtKKPbaCa/WiQzhaA8EQJJqelaD5AyItGc+GKAUotvR1rFyq+yDjwLHxxfFGULJBzf
         FgTVv+9ITRysjOWLIQUy0TBwbyF8zVJ8YCgrhmtFy2DUBj/5DxFbDpyTDsA+jNUTBxMK
         GTtTIFykjV7Q1gimkzER4pjgXoqDuPv5FF4kKiWwKN3ETHT+jNP9gfZo26RfXloTGUSW
         xVlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cri7NC6x0Mzy8VWqANddIH7dp+Rk1loyKLGdCGj26fk=;
        fh=v3pPU3c+pX6sYNBINlWk8WPAsVBs2M6x16+dTajzbVM=;
        b=Tz3cHJCeBL9h598SbkTYM49Ew5iy4UkG67a4ZhPuYNmkLnWl+If7FD0vTdqCCPTYas
         VcZYuJ57jg4XGA+nMzONPDeA4OQSnupYymajTS6CEwTFNYNLsZsL011eYnuFnVtlk5M/
         OfHvRe2/fFTiUhuhxk3YbQ3jpOVnq4msGXtbkrCgOc3P4dKXb7TNAkABn5XFS5UvXRSX
         FKc8hixxMXWeGCFZBw5BVvbCeH7JRuSk5kbY2PuYbL/3yz+uQuU3HxKS3DVQOB/Ho5pu
         up8o7v7I7VgPm4caaLDH09WUTKru+1x9gn63OPnbL0RTyBf+grnG9bONiGn+uupfiRMn
         1dFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796939149; x=1797543949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cri7NC6x0Mzy8VWqANddIH7dp+Rk1loyKLGdCGj26fk=;
        b=lAA1KuHCQZmTepOogLCnLyuobq74NB4JMgJ1hElgDc3tfDOtrPME578eG8e4owngw7
         j4yv5vK9hDD01WTaq0E+HZXkHF41ISGIugbfyeHQBGXImf4B4rGpJuhutj/O/UVCXzmv
         Dj4mnIgNh9A3dXmcaaMqTbyw6X7L+cU6aTFUKZ0XcoSgaguDvsTqvsE9Dadye+RHxp3i
         r/2W0X+oMWuTpanJIgiXcZTlogm1lOaP7Daslbdr3n0xuwWBnqeL4B16R9ZhLXsqS6vR
         8xc4F7r5yrnQOy6w3xVsr3y96aAUuslL+JXXinNM1KmUtWLzOAvfLMBzRDyI7QIgFCfY
         IMug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939149; x=1797543949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cri7NC6x0Mzy8VWqANddIH7dp+Rk1loyKLGdCGj26fk=;
        b=hLQoY8UxofCIUFBtyDernf081eJuGk7UDl7C5OBx8YdIr63iciZI1XzlW7gYzl8wK+
         q9WkNvm8shMzqaMQRmJuoqbDP2TO1gUhScmgtmcMJm94QWiZ0/MKvC1hAh0JM7AX6T2G
         K/adQACKaMti31NiWUAs5NoKGIhyGLrN6Pc9OeSPzottc2BuFUF5/X1sQzkEm8GAuOS8
         SZ3SAgD/FHfdpRCjTtQ0XGhCzd0X4h4p0jmtV0m2RImuEPFFH7OwV3Ob8zQ0w1sH1qEU
         HzDrJlrOSAjHSfNsx1ehFxPMEUYzWYo1AkNio4lgZ6VrpsqA113SNKWuUYqk7A4vhvMB
         yknQ==
X-Forwarded-Encrypted: i=1; AL+hErEUO2GjyqqDJEsP6JQGrs3yREeSnS7MEPD+MAALy59Uz+ha18sTMYAlSBG/2aaHyk7pjpfA7H4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUXVh9sUEYUUcVkkZqbufZ904qdAFuYET2Yo2xI5WWoVTMJ+DZ
	moHD8tYAIrOvUap4YO5mPpeT87XIykNr3P4Hbhy7+g3bBTkc425W4rjYYbN8cvIroxP3NG87Rdz
	BmyLS3NWEd8DHOOIvI1wWXDPnT8MF8NffEHwyIzLB
X-Gm-Gg: AZFdTZf9rsHv3CMGkkd6zUmm1g5GQPZLNa5Fkb2szV06G6i2DoITNXMMUmfKOPaTzYk
	iyI2FkqTHmSderFSARyNFy7xtUpp6NIkJYlr1tp83/ZxJFVPXqXpsNzebwOXmLgjByHCdkHSJ2c
	dEAfkg1dfe+0DFPAdPZzgCRLYi1F9BuWNsorKlkOWGu4+R9O5YXnPXJWb4nhvZjfPPFpbFprc95
	a1uJf/ug2Z8S4CZjviwSszR9vJnjlLdqeZmJMXA88KXzrWmvHCUIOwzYIUPdBzEshmO4pcOa4MF
	f5yOGoMMUZmzpaB9f8UPEWsxpHUs3TrEveTq8wA/sng6J/2IxvqoOhoDxHLLLd+MsIbJa56I4Vm
	lakIaj5h9dMuJI1ZLryXOkwQXDx89rC7tIGK1inxYMGfcAkYmlj3UZvjsPsZsmXMPyobdv4bTaW
	RIHzerUA3gjZsOe5XbgKvF4+dOXeMWThaiS1FB6bzQCL7qFyF/iNIxpulQWf0lBLqLce96vg==
X-Received: by 2002:a05:6402:4258:20b0:6b4:597f:50ed with SMTP id
 4fb4d7f45d1cf-6c1a2fa1920mr4862a12.5.1796939149010; Thu, 10 Dec 2026 13:45:49
 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208205520.309882-1-dimitri.daskalakis1@gmail.com> <20261208205520.309882-3-dimitri.daskalakis1@gmail.com>
In-Reply-To: <20261208205520.309882-3-dimitri.daskalakis1@gmail.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:45:37 -0800
X-Gm-Features: Aa3M54pLqsBbaBSppYkHMyIJaIEYBTQ4bExsfye9-uEVJtjRxp5ZKTc31EoF6xU
Message-ID: <CAHS8izMEVXksyNQbjXsLt54+t_4v-8T-vucp0Y-x+5XEXkG-5g@mail.gmail.com>
Subject: Re: [PATCH net RESEND 2/4] net: add netif_disable_subqueue()
To: Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, netdev@vger.kernel.org, 
	Alexander Duyck <alexanderduyck@fb.com>, Jakub Kicinski <kuba@kernel.org>, kernel-team@meta.com, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	=?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, Dimitri Daskalakis <daskald@meta.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 12:55=E2=80=AFPM Dimitri Daskalakis
<dimitri.daskalakis1@gmail.com> wrote:
>
> From: Dimitri Daskalakis <daskald@meta.com>
>
> netif_tx_stop_queue() does not wait for xmit to finish, and with
> queue API disabling a single queue is becoming more common.
> Add a helper like netif_tx_disable() (which drivers commonly use
> when stopping the interface) but for one queue.
>
> Suggested-by: Jakub Kicinski <kuba@kernel.org>
> Reviewed-by: Simon Horman <horms@kernel.org>
> Signed-off-by: Dimitri Daskalakis <daskald@meta.com>

Reviewed-by: Mina Almasry <almasrymina@google.com>
