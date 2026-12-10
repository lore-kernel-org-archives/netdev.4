Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938426;
	b=mTUIfPWUWBGHywbdb1Lp49IV9Z+OtGI5NAPKLQzSNuM3LCtPSqcHOaD4u3fuV8rdjYf/
	 Kc01yowExzdPIkO1D5Fa3RqGS9rgML919K5EbSmNngOVaoCB4CxUCSFx61M+b+1f06fwO
	 EjP5G1y5gKVYkHl48YECwDL/6LyTxL2CFHcrofONVYOhvOR69Zflg4/38P2KeUaFg7yQd
	 LwKx3nsMxN4xVxOx8tBoskFGftpjf9C5dDo0vS+3asbmdHiRPDxmUf5HHnSjo6N7/cQ/N
	 jb3g3qJrThLjZ6Hs4kIswHhc4AiP6tAegN1F+nHkffQalo4X3yD/SCO2BpepbMvVR9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938426;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vxtxBNUx0G8CgraH0YUgM07xYEZpGImlBCfrxiWybpw=;
	b=Y6YfIAbKVNqxTZ8iFCz8+QZ1eV8kt9Vlq5zGCLbJdnOVty96ccH4zQ0DZHxhdXu6VYdK
	 8oNb4jCU9Tsaz26pkaSdPHA4QY57DeZVZw+Bd7aLCc6d4YA7Z4wk+fA/q19K35UNy51lw
	 TFBo7Wel/jw8ujTzIhQUhJrtWDBQN7cumE2VS5AHhiNCgqRy7vhkZF7QUhu5USfbCXwfZ
	 zRQ6PePODAwYCHZkyMP3jnCvPCYoQLQ5datTRH2K24PYnvN3OK5T61DGx53aqOmZheGCL
	 6y+gFy4i1l0FbDluObMfWHMmGY2cwgk6EMABg1DCEB/N6rPdp1KUJj44OdgkZMFREnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jupvabG0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0546606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jupvabG0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FD8B1F00A12
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938426;
	bh=vxtxBNUx0G8CgraH0YUgM07xYEZpGImlBCfrxiWybpw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jupvabG0WjrbKi0mq2+lDj6SeWFN+J4OzYluLw/7N4oOb13dWgRnwln4Opdu/UgPy
	 j2pGYfXRY6lZoaFBs/DpPfV/y9cJZlucXJb5YkfZu5SCHWmfRVEQTMEY+703Ew9+Qk
	 USVdxyQ3q97g1oQHLVZbKOCJsE1aFv+8z+FCN0pmQCwkqpQvQduiXXEbHw0P8te9wO
	 zjL2VAhiCbHdYwBOyd2XLE4puB0xNLDWfqZZFzkxU+uKSmdBdm4+ozQYLWPuYpM+ad
	 DbkjYacyDnAFI2vrEDzmP+a20jO6YjfUUwY0QFKkCrxslpkZ7dDXZI+w1348bfK96P
	 HM41JPHOLBHhA==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b01c2f2aa1so2472381fa.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:33:46 -0800 (PST)
X-Gm-Message-State: AB4q+uHoTfxJZon4OPAzHt0r/7jxdms0fs+pcKrcb3rpg0TGWnK0B8kP
	RJFP63BmUBVBLqPGNVYAya3Dx+KrB/+zeAvbBtKSXxibi8eoOlBqKmTa9vDDtKi0PpoRfcWCezX
	+CE4AJhsVZS5eKwcnGjKafX+nJYizyJ8=
X-Received: by 2002:a05:6512:2354:b0:5c3:a253:222e with SMTP id
 2adb3069b0e04-5c505532e7cmr123785e87.33.1796938425235; Thu, 10 Dec 2026
 13:33:45 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c@kernel.org>
In-Reply-To: <20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:33:32 +0100
X-Gmail-Original-Message-ID: <CAD++jLnEAs4e4k-wExtDjEkZLvB7ARS2UmSObWe6K_m_A9iwBA@mail.gmail.com>
X-Gm-Features: Aa3M54pYAB99YYmqPpPyvIUuCJ1nvACT571tLXkLZxvY12OgnTAYaxHzIomooUg
Message-ID: <CAD++jLnEAs4e4k-wExtDjEkZLvB7ARS2UmSObWe6K_m_A9iwBA@mail.gmail.com>
Subject: Re: [PATCH net-next v10 00/14] net: ethernet: cortina: Fix Gemini RX
 buffer management
To: Hans Ulli Kroll <ulli.kroll@googlemail.com>, Willem de Bruijn <willemb@google.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	=?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, 
	Myeonghun Pak <mhun512@gmail.com>, Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 10:46=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:

> The Gemini ethernet uses a custom software free queue shared by both
> ports. Its page metadata, DMA mappings and fragment references are not
> managed consistently as pages move through the free queue and RX queues.

I have replied to Sashikos comments on the patches and I think these are
good to go.

If the problem is that the long patch series stress out the network maintai=
ners,
I can resort to simply sending one patch at a time and then send the next
once the previous is merged. Does this help?

Yours,
Linus Walleij
