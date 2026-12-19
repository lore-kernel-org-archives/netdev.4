Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797694135;
	b=FqaOWxRDK2ZOIgppM/VBPZ1sZ7miAmrPqG+CYEUq0lohEFpRyPPzgHbEK+Qo5+xw7H0W
	 5nJVNTNHLgvfsd5fEiFnWa6RLFYuq5PDSsNAYHJjxytwVyNgjh5zl8d3uchAjCBidKDwR
	 Th2ehPvHWJacuhbcV6do42CK1R6cb43MH/o3SXDlo0XDyUBfo0GuzFOV+4TA2o9N0RmwE
	 kTjDENX0Zl4ym60oDH5r7qY+eexu2nvY+mU/ad1yJsnu3Vowdro5Qix6CsWwROHjusG2x
	 ItG8RyDmx/vg2Anf9dSVmBLJrlejb2FMtPpi1pCe8rv/t+uz5QD1rcRHzdKwCh52Z7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=SxJ//fzedVJEID0FOnRHHY6Xrwghf9zBvLUsObmdvxM=;
	b=QGJKRJ8uX3dkryjT8n6eQnStTX9fyDuLjcwvQnofwlLJw9uZWdbtuZq5pER/4jb5wyi3
	 IDoZbzeQjObenNeMTHf7Je0+a/oNJx/ajxX2i6uwCafXe/dHF5a56nLX57v65cHBaJCA5
	 SClwH5h/XSCOFdHzgCn+P1brJjDvr+YwlMRY7c1413/R2H9XPsY4iBL8UOsfoePYE9xh2
	 +BV1f+W5WrkhJpJpch9m/gGD3FEjB+fFbJ59+yu0s1Cnut3iSDCxA4fi0gzCHp+Msel/L
	 gxK9BpSVGjqN28bOjqz16t1ybzzbdKiOkY/UkalxqDs27Iq7C6k79Ps6XJqTwgOLbNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="oHe/jpgG";
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE1D606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 15:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE1D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oHe/jpgG
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9211d51dd37so1520716d6.3
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797694134; x=1798298934; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SxJ//fzedVJEID0FOnRHHY6Xrwghf9zBvLUsObmdvxM=;
        b=oHe/jpgGhJ/h5L1qM1EeKW7RagPqKxt8hUwJ4HtPjJM70jE52V1glYF6Tm2avhaMVE
         RSI7ZPO6wRZwCtIYRSEuvRFkxgp2TxKhMhWT3tGt+CxQjIOj69SjcT+naJBYmYhdKr0E
         YNu4ccm0wlgILH1VTKXgkh4cl4TaB6p1q0wdgWexdL2JF+wuU5KaYkiiCUAgX09lvdbx
         xn8zSRBN8R/9qtwpSlwSqtW1jsfmne31pVj9oReXkD9xb1iyxHAoznnLbiq2R/0FLj/T
         otHFEN4iuC4pnnVwYLfkI5gx2lxFrMv7SWlSl1dBsziBPx0uPbJzcObXi5Agsjqi+z/O
         pOnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797694134; x=1798298934;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SxJ//fzedVJEID0FOnRHHY6Xrwghf9zBvLUsObmdvxM=;
        b=crIAPGrdxp2xRcXRmkE86pjzYVBHFV9f0YStBzYg2B75ZU6BStXZskEvuIvO+ucbKO
         kwvm0nlTA2KXgmrcq0VY6Ddlky3jsQsOs8xdo+bhgWMyrC1uTmO8YNfMHFookLMfAVU2
         QmKuXozrW8kJ2ZczV51zs/N8bE39O7qG04Czmb1Ip67Gfr5vKoryff6LxXBrqESzt99E
         1ZuIBokinmUsjGJztD4RU6AJBIBMif6xZdeaE/uW8rpUY/oOTfdBQ8WzBoMThnnJsZFz
         dqvC1xNGfryPVrx0jb8iJlLmHbUm4PfdgCyw067M3DPriYIs5AlWBZegNjpNp3ko7iZQ
         4tSA==
X-Forwarded-Encrypted: i=1; AL+hErHOfgR/tkPuUfBgdgnqARiS6uQ48hbT6acPFyC6aSjuAA4EAgcipfA2KfV+ysFq0Npl9A3rZ+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uERRz/tpd7wKL3Nk4Vyg9EiWFznaar8fZ1xF+PJKEOgkzXGZcbX
	3INuyJlOT0GoxdazTdBa88UALXUacbV+j1slPYTybFgREbuEWLazwOqOeKaxxzTaW1M+YJLKB2t
	iJO2VgakjHw==
X-Received: from qvtm3.prod.google.com ([2002:ad4:4483:0:b0:921:db34:3254])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:d0d:b0:924:2ce5:2b48
 with SMTP id 6a1803df08f44-92471c1c017mr33927376d6.38.1797694134057; Sat, 19
 Dec 2026 07:28:54 -0800 (PST)
Date: Sat, 19 Dec 2026 10:28:49 -0500
In-Reply-To: <CA+TLk-6LpuYsCkHdUnhPJuL7ZaXKBMGprxWQJU2PgGd61oQkJw@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CA+TLk-6LpuYsCkHdUnhPJuL7ZaXKBMGprxWQJU2PgGd61oQkJw@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219152849.667384-1-willemb@google.com>
Subject: Re: [PATCH net-next v2] net: dsa: mv88e6xxx: size ATU snapshot buffer
 and region by num_macs
From: Willem de Bruijn <willemb@google.com>
To: Hanyang Zhou <justiceupholdyqm@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Florian Fainelli <f.fainelli@gmail.com>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Luke Howard <lukeh@padl.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 20:01:23 -0800, Hanyang Zhou wrote:
> The ATU devlink region and its snapshot buffer are both sized by the
> number of forwarding databases, but the ATU can hold up to
> mv88e6xxx_num_macs() entries (which is 8192 on the 6352 series).
>
> Fixes: bfb255428966 ("net: dsa: mv88e6xxx: Add devlink regions")
> Assisted-by: Claude:claude-opus-4-8
> Signed-off-by: Luke Howard <lukeh@padl.com>
> Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>

This patch does not apply cleanly to the current net-next tree. As a
result, the NIPA checks could not run. Please rebase onto the latest
net-next and resend as v3.

-- 
pw-bot: cr
