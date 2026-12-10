Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796899449;
	b=CEz43nRm/+Hr5xHo1zbdQD1A+nXizR7dMUNAb7NV8GwupNkPNcUVHNCycS7KH9zTvjwR
	 WmvkfYMVqM9OdDaulFilF3pcnzrkyr/qLKDlK50yWGDkCGdPpOjKb33EEDlAmPczJihhz
	 jtMSQHzsW5mlDZWd759peprV9JHhr6mtYhFIdJIMUnn5UP4C3V2l+5pbRiDY149Y2Jb5o
	 F9xQqIrY/KD/0W9h9+sgDWAFYx10K+gOvOE91qqQK1Zk+ZPTvrw9XQXQMnvvGcK1ZltEt
	 51UWAKHDodPdy8UtbVkI1myHErv8bahshjqO78bx1Kz6vCXjBVVezkDR3RBN6twG1mA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uH19aMzMzRkN6oCuhtomirqNx09XALG3M+0ki+zI4tM=;
	b=aWGrOV/uwsEjCu9NDvRJCQS94Yfm5/j1Opvoo1Tthjdqs3cHkZWZGdwQ5ZdOWgT0yynt
	 N0J+EoCQxRfsVxsfvsfsjAv6KJbZ+bKZyKXDCCyr3kaIfmR1t7vJtTG15m4/25AY7Ozkt
	 g95jbWmS33aoFyovEdXkwvvWEPMUvH4Cj6U6t1LeSB9pzy1UweG1Oe6wZF6OOQsSC1ZHQ
	 QYr/q9LOGRtbNIh2q0XZq+V2KzhQwNtqYn3Wk8q7ZEnjcJciyvkWxutNivDFGj/rCKjzM
	 RERPqM1oz7hvAx1SaE41kPCTcH1ZJ31sgXijkn2zVL8nSdZq4X8B4g/mkRouAH1fALA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ouN/fnBc";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DEC606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25DEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ouN/fnBc
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so16910615e9.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:44:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796899447; cv=none;
        d=google.com; s=arc-20260327;
        b=hxjLoqecssFkETREjXHFSfkunWmz541mdNzQCf6yAU5h4pG9R4bdKFNbkMul2nZO6n
         DiLoYOk/NNXl8501yQkFjKb7pnGMPJ1twpIdGTkLgRXp8T+XycrAs2DNnJSXVbys/jt8
         Oz7cCjIkXumUineBMIej1xP9OWGm5O5DA+JvaBmwCU7cYYnO4CcClvohhVHSi8SjBwDd
         Cu0yU7KFNDUXYsI2lEoqJmdQ6eTCPJsL8dakxBy+Eeh8q2qVcQ5i6TDN3SoQv+KlqfZa
         SbslUb+/Z7KD/jD+yo/ZuJN+pXuXqXMUxECH/zVmQmHGFwUHAkp62Iol5bO0lLQdc+mO
         k4GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uH19aMzMzRkN6oCuhtomirqNx09XALG3M+0ki+zI4tM=;
        fh=JZpuoBEHn1JwdvE2cfKDQIZQtLfkkvFlIIYe5upVSis=;
        b=WFInq7dBUWyGd/O/l1zlyjWQ9OpUJ6Uiud5VkxGvF3lV2Tw9u5vOT5KxMYg/mI1Aee
         kneaMrxs8TOGxi+N3ZM1fPqdbTgV9uWIfZBbc39LVJqKbAu6bP0zdAmJTAFTJSjDwFZu
         mgER3VkuvXaxALrW6C/VefszwgX6H99naZIlHnnLb7cPpiw/kFU/Wpn/TZQJ0+A2cBuy
         zFPUhqYcrT1XOEk2CSFLMAye9nVNmCEqZp4CFZvJBUkfwB6M0q5PLkOvydssE7JVucBU
         3Xl26GekRf/VTw+ZdLoMcSIHgL8Z8IGh/7gRfz6be3zh5xglmIliJroM6w2DJMjDI6Ww
         0ORA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796899447; x=1797504247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uH19aMzMzRkN6oCuhtomirqNx09XALG3M+0ki+zI4tM=;
        b=ouN/fnBcY1cDpBYYJp7Hv5hCSbNqaTKUXX6JMMljp+KgH08y1LlRNj0n/7NmtSGoGL
         ytjFhF9I00SdiCeRhjgHIg6ZYi8SkkxGjl0mWooNALAyNJZVtNQ7e3at1jkBTvy5vW8Y
         +51c9MHAFz7VRuhLemkvoYzCb5noGinTesn9igCYIBK4Be+sHTvNmEZKbmkwkaFElRil
         IcGsL63y0GS4U3nqHjX/MJYIjUdOtn1NUtVhOV6d5420NFjJPXmZG5ZlW+EjstbyZdAU
         0q1BHHrVDTTNC7FV445QjpRnV6tPcyG1baPTHWTWn6uUgC0IcK4LLDV2qPKMJpvRBFOm
         qLfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899447; x=1797504247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uH19aMzMzRkN6oCuhtomirqNx09XALG3M+0ki+zI4tM=;
        b=da1rHRk0Ep4ZgE1QwWf94OIMKpdQrRtGJemuwadCIfdkfcFmdnYnBiDKsNQGWBqtBZ
         88dFjgNnzhlg+uPWX7mBujWoHZTnumpJ+gVQINAh1oRXYGZmWl7yBVHxvuK8uGwuevSM
         XITEBnlm7oqVMjahkbpSE2xZdXa/lAjfisk0NzNiTYXIQP10t9WVu1uQ0af2jy6qV1q2
         eVAsPfNfX9HxlnxWcVUgjvh5Ui6unpaoU9pep6gaLjqGmlV0wzUhnZByXi33+voVcqz4
         CNQcidRn7l7pk91JgHQYnraiTSvBKhHhc3RaWmw/M91otcWwSBOkBrI+oEMMminBvfX9
         ZiLQ==
X-Forwarded-Encrypted: i=1; AL+hErEt/T+bXA40GY012Bbcd90qcNN961HNrdH8pNd94enJlQ0Yl/Ay6EqO/6y3ND1caT4PyTFbHZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z95IgWhb83uZDefcmbYkjCkrW7iPl+4RImEQKk+hzJs8ZzehZ5u
	krlBvdxD4rRw5x3asqPc93Ag0cLpQ9RMdlZMFFpM2KunKnHdUy4N2/8/F6iQWXQnJ0hqkJ4+m1M
	0wuzX15nmvdE4eKBnOQ15qNcRSGVN6At5bV7hkfqy
X-Gm-Gg: AZFdTZfoWUNjLzKTpzJV2kmuwN2a4xoyjFQD66/hz6Z1VhuFlE13RJFmHcphh9ZWSQe
	KVuWASHq37hQCpEDhKPH+oYZiNc7Z26/STvhDgvf3Wu3QTxQghTONfe8gAkUmDUt190fWsuYUg7
	z+spe0ipuslq3sJzp0DOjj9yTD1o88JZJtxpCK5fwvHhOdYHPQrXr+ObUzYNOHXgcZHH523U7PZ
	lrmA2lI9hQFDHI+TVuDdHOd4U5wrompWLbmRPCIGBsmnxfXhMlAdWcMBZmWC3BrAEnpna8HTynL
	qU0dGrcT6wnwzoF9IJ6LhPPYuoeeMxP+o0AmLPRUj0mD2Wir80kR4tEpH8KC+WxxPlO4J9Q5h3u
	fp9u8j1E5D7DxYjwQKRRo0XTtZmZe1mW3w0G6nQK4Z3Mkpn4M5fP/w7H0arL3iPtOJkZaZ3YRQn
	Im5IGtmBbW/arTA3p3t+dXivrbcDwemwhONRq73hA9R0+cfRh6Zcr+svI=
X-Received: by 2002:a05:600c:8b85:b0:4bb:679a:86ee with SMTP id
 5b1f17b1804b1-4bc0ed3100bmr94078435e9.29.1796899447246; Thu, 10 Dec 2026
 02:44:07 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-exp-phy-rs-maybelocked-v6-0-9906ef758ec7@gmail.com> <20261210-exp-phy-rs-maybelocked-v6-1-9906ef758ec7@gmail.com>
In-Reply-To: <20261210-exp-phy-rs-maybelocked-v6-1-9906ef758ec7@gmail.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 10 Dec 2026 11:43:54 +0100
X-Gm-Features: Aa3M54qM1QYoE5ddsssoQSVJLDQRfKJoHKLUKj0nXZl6BSVvVO1MdJwXIdqPKCc
Message-ID: <CAH5fLghhLL_gx64-G6gO5zD3Cr6KomMucS1KMO1NZ8kMA-NiPw@mail.gmail.com>
Subject: Re: [PATCH net-next v6 1/2] rust: net: phy: make &mut Device mean
 exclusive access
To: SeungJong Ha <engineer.jjhama@gmail.com>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>, Trevor Gross <tmgross@umich.edu>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:10=E2=80=AFAM SeungJong Ha <engineer.jjhama@gmail=
.com> wrote:
>
> Every callback gets a `&mut Device`, which assumes exclusive access to
> the device, but some callbacks run while another path holds
> `phy_device->lock`.
>
> Make `&mut Device` mean exclusive access to the state that
> `phy_device->lock` protects, so that safe code cannot use that state
> without the access. The methods that use it take `&mut self`, including
> state(), is_link_up() and the autoneg getters, which read it.
>
> Document when PHYLIB calls the `&mut Device` callbacks without the lock,
> with the phy_mii_ioctl() path outside the guarantee, and fix their
> SAFETY comments.
>
> genphy_suspend() does not use that state, and the MDIO bus lock
> serializes its register access, so it takes `&self`. This prepares for
> passing a `&Device` to `suspend`.
>
> No functional change.
>
> Suggested-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>

Unfortunately we can't make use of &mut to C structs because the user
could call mem::swap() on it.

Alice
