Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427721;
	b=vxJYZGnas9Tjg4yEq7WzUCTU7sR4QpWD9fmw+yDA4Q79uTVvczTA3cyzWLMQqlV+oV64
	 nZKAAGTNhbV+d5tKOaVz44bSaND1ZisiatC1GlvVIWe7nbcXapzossDnFQYmvS546zVIy
	 W8tpBa75NPnm+tMTFS7bdkyGalxboibmSRlCsPoVLeZroashc16eMEmtSbPj7kwadK4Jg
	 gEML7nT90kYDp7VDgIu8rzFM2oQpfFTz88ypO1umnoDqJs1ilh9q1bBgkU0qgdywW69iK
	 LsB39JrqKMWGtAaxy9Ppze51q84XtVGsPOvIa+aUKkRXm4xelob1QqeTBtXIuzInXcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=meYhrlGz7BtySK/ZRcCMWthi+W93iUAuLU6Elc1wcZE=;
	b=aEtZxXmKbbiyKIcls1aXcYZLmO+C/WCUka0lhxgayv1OfdpLQj0t95qgmlD8eYBnbn1N
	 DhqwxEp8DdxTPMZpblcY3d0Buz+6P75Ol1ADaRrdFi4Af2pDAlpAOgLLcU6h/on07hvAO
	 c6mEqLkbmrOJpO+QLi7BUMcmj4deWvXCrcsiEMQWw19dCLAYakh/SwZVmMwx/yH0H8j7o
	 UwbXV4bnc0RF8mQDYfuBqjLhQexWT/Boy5TY1QC8LvTppf/jQRUxneJnnTbjB+UXPh3sz
	 CjYcbrJPYx10Xis55VR1Jiwi2LnIdCUbFTDMmhzACFO02+hB1q7gzdSrCAIu7XACzxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOaJ5NN4;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DBD606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71DBD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOaJ5NN4
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2353259a12.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797427720; x=1798032520; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=meYhrlGz7BtySK/ZRcCMWthi+W93iUAuLU6Elc1wcZE=;
        b=KOaJ5NN4QOhtjK8VsNDTVcxjkcLgUie3QG5mXB/USbI3nhWmpNybPEvDMZWcz9UBs2
         H01V0WqBVvhIz3a8EOqfXuFvQEBkMh+KJL8H/BR72iCnRnMq9SGKziyYL3zhfQMQe1kP
         J48egnSrb5Qwkq7rc5/KamZ64SMgBsYgV5R0aN1PzZyf7oyI7xGj5DApIWzj52rcrzfG
         X3pBJwBDRKimMUnpb/zgx4nTXn6zlD3VN9CmuV5cktou7s4/sxdnV3XTCkpCwRuEoNVk
         8gSaSU7j9XBBQB3AWAFsWZsTvdCdBuGCweERAa6TxlcRdoKToJgi53utZStKz+FcEKgM
         ZiMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427720; x=1798032520;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meYhrlGz7BtySK/ZRcCMWthi+W93iUAuLU6Elc1wcZE=;
        b=Kl8uFW3VOPRcohC41z2/vmTEyOxfDJxzWYsklDlfhYojHAJYFK8iZ1F6Fvhw3MC0OL
         lRb5nSxY4LfFF8TV0WSpSLFbObxVD6W4RtvXqqo5W118x1J73tZtDa2nLYfftJn7D6jX
         nmN+VAslXArMHuNJs98gP22dKgwwZiKElPGwUNWz5Mvi8CyaERu9ryGBZwzqyursjXBv
         oCT8X3MScH0zPs6nQLLOUecxae9XA5KORiEhCBQ1zd7GOhrtFRtgSAl2TvJObU1SxS0C
         yaleg+wh5STw6NDMZJ76mrAKYg78SEv8zBHPYkSnie2GsbRf+o+1gfiYsvZsQxEaDtnZ
         AsNQ==
X-Forwarded-Encrypted: i=1; AL+hErEOoDhV+MEgVfGxFs5vQeRtAG2FWz4ZuTb6Fbr8TbzAhdJ/jYz1YxJ1WZkXwXjJdmqYMLukuEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmLP9fOnxqTxw1+dC07RuMVe0LBuPbZxvd4k+wMJYhsJwd7a7m
	N2UVkyxi5acK6OtjARoDf/dhpKRc0xw89DjeKj4Glvi4MHkhj5AYibrV
X-Gm-Gg: AZFdTZeiJ6zDeO7VYdmKulPlcjdy9QIMHYk8XbXyMV2XxP5pCPHDyCvO4TNxHGQ6GJ0
	w0pZQdyKRrV2+U1loo2cZWEUH63mgm91WgPKBNiB/a+xnnTtMLy6a4TdIvG6RUnTKW3+5BLulHq
	7CITqEbVW9Vqq+2Ug3/8YEQ0Gv0CLtgrVGer6vR2BOEwnosouDoUHKJs9BATbYM8iEr+sqrY6vV
	H+4ZfA/8MdU+BXPAsWxF9+JloGWlWIUk+x9sMhJ1NTKz0qkZILf8tljnAlWEUclHsMfbeRfwymG
	h76ZrpA9E8AGx7ahaJiBsBDuC3Kazpne5IIVweaxP9R5ZAl8lCtrtCm2lop2k9RzmQ2vKn5oPdr
	yAOoBdCRPALyGNwZDR1F0WvT0tuoHYXiAJ7Sb6VpGmMgzuADSm/Vr2ouqsCC1tlV2JoGl0TemuM
	WHTtXPLSHJ+XzaBU7P5vwyrcklBOJu6tw6z6Mo4b05WGg6IIuTFuTchjzRwNva6iMkPtoWu/L5d
	dlAkEGp4SlgqzKyCjnbNaHnrPQWrb0LXcZZ7uZQisPeX44trNogyXX7mO2Sl2hyxXfMJY2CqqV3
	Z22JR/oHKzYyarc3ypO2O5zTkQfZ8snZpKwLBUeV3kYUAAJcosm8d5iVFsfMjS9TOwkg3rtDlLr
	fbVUvULtGHRIw
X-Received: by 2002:a05:6402:274c:b0:6c6:7d64:4bfa with SMTP id 4fb4d7f45d1cf-6c93330fc15mr2064389a12.23.1797427719452;
        Wed, 16 Dec 2026 05:28:39 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccc00b5sm6055092f8f.59.2026.12.16.05.28.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:28:39 -0800 (PST)
Date: Wed, 16 Dec 2026 13:28:33 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 roman@damex.org, maxime.chevallier@bootlin.com, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com,
 devicetree@vger.kernel.org, Netdev Sashiko <netdev-bot+sashiko@kernel.org>
Subject: Re: [PATCH net-next v3 02/10] net: pse-pd: Add a voltage check to
 avoid integer overflow
Message-ID: <20261216132833.54ac9775@pumpkin>
In-Reply-To: <20261215-feat_tps23861-v3-2-a6c9edeaf9e8@bootlin.com>
References: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
	<20261215-feat_tps23861-v3-2-a6c9edeaf9e8@bootlin.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 10:49:57 +0100
"Kory Maincent (AddSecure)" <kory.maincent@bootlin.com> wrote:

> The calculation of uA in pse_pi_get/set_current_limit() can overflow an
> int if the power is at its maximum of 99900 mW and the voltage is below
> 46.5 mV. As the PoE standard specifies the operating voltage to be
> between 44 V and 57 V, this overflow is highly theoretical. Let's still
> fix it in the code to avoid such an issue.
> 
> Reported-by: Netdev Sashiko <netdev-bot+sashiko@kernel.org>
> Link: https://lore.kernel.org/all/179686506770.3148.2838849342671972061@kernel.org/
> Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
> ---
> 
> Changes in v3:
> - New patch
> ---
>  drivers/net/pse-pd/pse_core.c | 14 ++++++++++++++
>  include/linux/pse-pd/pse.h    |  2 ++
>  2 files changed, 16 insertions(+)
> 
> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index ae31175921a07..515a0e0026cb9 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c
> @@ -785,6 +785,11 @@ static int pse_pi_get_current_limit(struct regulator_dev *rdev)
>  	}
>  	if (ret < 0)
>  		goto out;
> +	if (ret < MIN_PI_UV) {
> +		dev_err(pcdev->dev, "Voltage too low\n");
> +		ret = -ERANGE;
> +		goto out;
> +	}

There is a check for 0 a bit higher up.
Why not merge them?
And put both the read value and the limit into the error message.

If the read voltage is a measured voltage then I'd also allow values
that are 'a bit low'.
It isn't entirely helpful to say 'error' when resistive losses have
reduced the voltage to 43V.

David



>  	uV = ret;
>  
>  	tmp_64 = mW;
> @@ -822,6 +827,11 @@ static int pse_pi_set_current_limit(struct regulator_dev *rdev, int min_uA,
>  	}
>  	if (ret < 0)
>  		goto out;
> +	if (ret < MIN_PI_UV) {
> +		dev_err(pcdev->dev, "Voltage too low\n");
> +		ret = -ERANGE;
> +		goto out;
> +	}
>  
>  	tmp_64 = ret;
>  	tmp_64 *= max_uA;
> @@ -1976,6 +1986,10 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
>  			       "Error reading PSE voltage");
>  		return ret;
>  	}
> +	if (ret < MIN_PI_UV) {
> +		NL_SET_ERR_MSG(extack, "Voltage too low");
> +		return -ERANGE;
> +	}
>  	uV = ret;
>  
>  	tmp_64 = pw_limit;
> diff --git a/include/linux/pse-pd/pse.h b/include/linux/pse-pd/pse.h
> index 17738ffcd224f..c0c83b5b0873f 100644
> --- a/include/linux/pse-pd/pse.h
> +++ b/include/linux/pse-pd/pse.h
> @@ -16,6 +16,8 @@
>  #define MAX_PI_CURRENT 1920000
>  /* Maximum power in mW according to IEEE 802.3-2022 Table 145-16 */
>  #define MAX_PI_PW 99900
> +/* Minimum voltage in uV according to IEEE 802.3-2022 Table 33-11 */
> +#define MIN_PI_UV 44000000
>  
>  struct net_device;
>  struct phy_device;
> 

