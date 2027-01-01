Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762516;
	b=Fa4RHlEPuhnLwzImaOqAKzDI/8pK/lLGjXf34Z00I2dHODpesMeSJ8s2NaVnDcPzOdPI
	 UsqRkC+DRROjXbru0LSVspIzAGduu6atEbZHlugqTdbIfY8WkhqWixeImiI+jdUdJrhbM
	 3DbhLDjilsaQk4Qlit5JrCjjkworMmMxrHZ9NXe8+cEvlEE835MvaUomVagEa+zB13weo
	 ajcAawx+MeGoWVObxqk44LjxCiefX9tYNt6yL5a2XAQ4EhdfhXcKr5X+FHel4UtFugPOQ
	 UCZab/8Eb987h/6FWrIGXK6jrQhpBdlDUQBoFmjpM3u3Nshq/bHlcT2d00BsAI1Md2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=zLld3HQIX7euNQ7dMrL+pvpObh/eU79RY027EETdf4k=;
	b=YaxriNu4aYJlHSqefTs9YVr38zx4/WUmpcetSer9DwDHSi+/cRpO7OVCUdsbIy47v2MC
	 aEMvu+1fzdmfuub4MpHT6vZK3Z9M9LqQu8xvpwry6to+AKEaxZhA2PM0P48LiRO/nKSD1
	 FiVHvq7qt14ziF3fp1AB679ds74aHmrR9aWxFEWodYUX17v99XsFFaleDAFDADxBWU/LK
	 S5kNLZrXbKN9RQmdREXpmaRNoCQQcDmEPj1lIJuXKYjRNxlHKiLGwb9eRaSU38NV/Hzkg
	 6MBgNtRrpuZK3Cj6/P4WMdqj3nq4hiP63EN5HTF0W9UYSEtqHnKLfStdD+7S6C3DveA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mjB3qPhl;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314D7606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 00:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 314D7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mjB3qPhl
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fbso1208432585a.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 16:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798762515; x=1799367315; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zLld3HQIX7euNQ7dMrL+pvpObh/eU79RY027EETdf4k=;
        b=mjB3qPhl1DrglBapSc/kdkoGnx2k5hLXk/DAODq+XvuVRteXkK0RwH02kdFFVEECyp
         MzOY7IyGtmkDpO1Tj57nEyWHvI7W4dc0e+evVne424+poXm0vTuL3oNktHXTkwdER2QO
         9zmrZiLYhG/U3c3UzV5CjrgRFOfY794/u1yogwYGXgQqKUa8zxV4I5AsrrZdeIgASNF/
         d9hWqCiHz1l6Vd4/WANzTqJXSMaEIpktvzhSy//R9RnADiKgv0oKNl4TRa2ko9rAGXlw
         SdH/rNV4hyxPezMalk2U3s4Dqca9CpccPNMwSi1fNkKcs4bP8ru/TNrNEphjWMyZUSn+
         Lm2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762515; x=1799367315;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zLld3HQIX7euNQ7dMrL+pvpObh/eU79RY027EETdf4k=;
        b=Aueg8YlBbPeXCCwtj57QjRe/BPvCyHHzJRY2zTe1FCsMpA1x8b66zjF0L7U2F9AC8l
         HMzezdGNUpY6lYGc/3Ol8YjIHGsSMxtddsA4k2jqJwh9rsWksgM+9+bK6CrMmQEZjCaS
         FT/eKtYP7z9UWvgWRZfFxwEdx2vmhJoz4HsS0gc9LLh477EgVoyfiOxYcXHaN7hNL3p9
         m+a4NuXz4I9UuODpt60XgKzKv4UEb/+jkZ8hwukAkkfXE1yBxTgbmy4o5woGV9+xHtf7
         TRVE05fV9+kITkyXE6MpCuW0mn7+7AhtTOof59yQeUmwTlSU4j2CH4TTnTVktwkhJG1U
         DQ8w==
X-Forwarded-Encrypted: i=1; AL+hErFURU2sH2tMHdlehhrnHSVeZjcIyC0kJrbuGmZx/Az+JrG2bHdiKedw3WwhMuy2roZ6u+eEmuw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkuS6LLVHhq2n9nJb9blD3VvB9tWc6LBPANCAZmAPMXqcrWY1o
	M6EOnR32bw0down+GgBZT2npRD4t18Yfo6V7dJSW5OgT9DP0ySMKz/MEq+z0PdsSYvK+Uous0pS
	6SqjCl03myg==
X-Received: from qkak11-n1.prod.google.com ([2002:a05:620a:a0cb:10b0:94a:efd:c4d7])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:46a3:b0:96f:60c1:b10e
 with SMTP id af79cd13be357-96f60c1b1fbmr374406885a.23.1798762514737; Thu, 31
 Dec 2026 16:15:14 -0800 (PST)
Date: Thu, 31 Dec 2026 19:15:14 -0500
In-Reply-To: <179842167863.2162195.6405559542574195315@proton.me>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179842167863.2162195.6405559542574195315@proton.me>
Message-ID: <willemb.a3d4fd8a1ec4@google.com>
Subject: Re: [PATCH net] ieee802154: hwsim: fix MAC802154_HWSIM_CMD_MAX definition
From: Willem de Bruijn <willemb@google.com>
To: Lee Keon-Hyeong <leegun25@proton.me>, Alexander Aring <alex.aring@gmail.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: linux-wpan@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Lee Keon-Hyeong wrote:
> MAC802154_HWSIM_CMD_MAX references the undeclared identifier
> __MAC802154_HWSIM_MAX instead of the __MAC802154_HWSIM_CMD_MAX enum
> terminator.
> 
> The macro is currently unused, so this is a latent compile error for

If the macro is unused, better to remove that dead code, for net-next.

pw-bot: cr

> any future user rather than a present build failure.  Use the correct
> enum terminator; the command values and ABI are unchanged.
> 
> Fixes: f25da51fdc38 ("ieee802154: hwsim: add replacement for fakelb")
> Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
> ---
>  drivers/net/ieee802154/mac802154_hwsim.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ieee802154/mac802154_hwsim.h b/drivers/net/ieee802154/mac802154_hwsim.h
> index 6c6e30e387..4cd740e3f1 100644
> --- a/drivers/net/ieee802154/mac802154_hwsim.h
> +++ b/drivers/net/ieee802154/mac802154_hwsim.h
> @@ -32,7 +32,7 @@ enum {
>  	__MAC802154_HWSIM_CMD_MAX,
>  };
>  
> -#define MAC802154_HWSIM_CMD_MAX (__MAC802154_HWSIM_MAX - 1)
> +#define MAC802154_HWSIM_CMD_MAX (__MAC802154_HWSIM_CMD_MAX - 1)
>  
>  /* mac802154 hwsim netlink attributes
>   *
> -- 
> 2.56.1
> 
> 


