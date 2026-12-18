Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613659;
	b=hjGfLyXTTjrfqZfogC0ac+xbaxQ4n9ufzRxiKr2D+JBcRToxx8aL0YFreugd9yOaLsx1
	 oOSKHYO+2RxH+OmSqbNx7TDFxprWA67sAj12twMiHvvX7j8IJ1y73k93sgwx5k/6mhfHm
	 8Z9GJ/h06B8xQWsdlY1qH/GIOO0NnHC3WpbKrTrDLYF5EyfR0DRBuytI236PpdTUjrsbV
	 7pFlmRpMDOGc9SOkU83DLykIlNYon/HepHeJ9O6IAmHc5ZzgOeJ/NGr2zQfpMlR2N5zw6
	 to75BRAlIxsrAn082a5K1hYm1v52XqHK+PCsaOdw7OxGVXaglXOl9GjNZIC+vT/QW+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
	b=2Y7pSGGGmw/jQicrCOHhU0DLXfcQXTIsk3sdKy0fQrcotXscu5uXKnaRKGSINWR1xkBb
	 iCFNHTJcMpH6Zgq+LV4InmKbbqa+fLu1TJq4HqBvoPeEPHxMMm/JTFPlVZnyk9K+eW7r/
	 ikrQFesDhgD1nt8oSYdSAUnrURfmheL8CD+a+aJhtlvQRVaZ6Yfsy9LWX47Jy9mDZ1qlm
	 i/kfuTQDtptS4JSM8D57cxjVN8EavnTrgNlPqgmIjgXruCYzCJ09BgBoHFq2DO9kyaf/j
	 tFxpkUgXVj729BzL7UosBAHKTI9QXssHJoawa7hltxD2KfKTYYxrAmCSbQvkkajfuyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RYkNLLj7;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DF1606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61DF1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RYkNLLj7
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c56c8410f28so146549966b.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797613657; x=1798218457; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
        b=RYkNLLj7/ewL6yu0wI0LYrUDjUBNVr6C/KHIWb7vfUa3yqlQeae20gMKiGF/aCRyQ/
         U+yuW4LS5kmtcMnbDtMhCLq454edSlDmXQcFtK7kxxGjPWHa35lt1ojDZNJrXhkxLxmN
         ew6J8JSp4VBCzpFWL5Q28f6XFv9/4msJjReBKThyfU3Ulktbl7HVsoXiFnAfC0N8PJcz
         0kUHAHP/ZASePHTw3x8rJWzeK0bgqMgNIJCjrz04BQyIKKNvbu6nxb3Z9qEuSDDGnV3Y
         VMWhOddFEMR/XJpyNGYcPKC+VBhQ02UHLtteCc+hGKIeIcMTigW0AFMishirt0j5uCyY
         57lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613657; x=1798218457;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
        b=O4KKAv0k3vXPyFpHXFjRTAve6zn3gmVxzHNCJu+wBQYvjaEr9jZe9bG9Tr1/3O+MJM
         rPF6sSKr44IC7Vh9Vo5SiswT1sUiwc58M/8ZsfDiw61wqufBAhEitriS2iJIw8M1Bjjj
         yqI3AjOLuzVk9ymhf1MbKTkY46/tBGviQnUZF31pb7PpavxOnQ25vnH2y8IKplLb2ktj
         nOhvPgdBJDp3iYPagVeAIPr6/QnSgJj7lj/oNufJy+Xf4BYgZtUUOFHVTQussAleJcnl
         fxYmS4eVd6HKtWCCHThGRNe1GopqIRUmkZmXXttrLKf/tDjNykZMEj6M+7Hlvk7ZmZPr
         mz8g==
X-Forwarded-Encrypted: i=1; AL+hErEf1DKqm2zNJlB4nPF1vRi91w2DQxvj9MAXXMuIcdE+lvBYgWTQwQzwn+1O7/odCKPOE0V9XOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+cFP1Yt+mz1yMms3gj4ZCuqZf6215ktC+5pzNmaNBWX/rdKSA
	7oDGA2NWQRtjFy5IXHOsA1F63swRSKZJmwNL/Ptz7bszPFpddNtELfNaFiCxO/y4IwQ=
X-Gm-Gg: AZFdTZeuAENhLhrDlIWc3grTZhwqY7NUUo8los29aIXQQKu4fHaIMgHUmpKtlHb0fZq
	jctvqykGjuzSI1PZ+6P17qhT24yz8w1bW+6loFjWPR9gkrwR0E7iai6OE0Ka4KD/45wBpX4Eh2z
	2bfCEFzMCGK6q9tcgNKXKENDF7EX8LxhyM+QQkCNIj2j3ZiArUTjj1Ro4vBrzUqOePylvmN9kGV
	nLBZ7rESBGnBrkRC5wIG3+6D+J1x+L5oQ08/UUaC0tGaDno/1XkOqhsrS8dSAR3CJfOAvb21GWU
	BjHpJ+Zt7u9xwWJAe9qxG1s9bRwZsFyQEi9Qdd8U0vklchVCjUOxpJ7Q9zRLCd+P3QIepeR0SMS
	TRSo55yNq8fnU3L1orpMYowiVV/DtdCmG+T3sJPlJvCJ+f5SOXYytz5+9PY4TBLJQyth0khRfZH
	c5PgVikWsp8+a/1ORp/FqHKbL8FRlENk9UBcsRHooiLaN+gF2HEPoZs3NkNY6BZsJAzogOvdCSG
	yd4x073aj/1nHwhx6bhzk6wrxkwDtXrAZScwhS2al8Ehdk97Czb4yoEPN+cYdqbD0FL0tEog7Kg
	8NT7cz/rwpN9VeLrH2K26FriTECItR0+6D+KdBF/plRn93jDkkC1gSC8kIK/Vm9tP5GEsehQ1hN
	3A9LykWZULI+JtSmG06VpqLqhBRch4vvBzZD4ew==
X-Received: by 2002:a17:907:b411:b0:c57:4fd0:69d4 with SMTP id a640c23a62f3a-c5991481757mr37633366b.18.1797613656661;
        Fri, 18 Dec 2026 09:07:36 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm22683388f8f.4.2026.12.18.09.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:07:35 -0800 (PST)
Date: Fri, 18 Dec 2026 18:07:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Han Gao <gaohan@iscas.ac.cn>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Chao Wei <chao.wei@sophgo.com>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Richard Cochran <richardcochran@gmail.com>, Chen Wang <unicorn_wang@outlook.com>, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, Icenowy Zheng <uwu@icenowy.me>, 
	Yao Zi <me@ziyao.cc>, Han Gao <rabenda.cn@gmail.com>, netdev@vger.kernel.org
Subject: Re: [PATCH 03/12] clocksource/drivers/sg2042: Add the SG2042 shared
 timer driver
Message-ID: <ayVnvmKMc9WG-sTw@monoceros>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-3-f0466c2bda53@iscas.ac.cn>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="cfu7qlys4bwye75e"
Content-Disposition: inline
In-Reply-To: <20261216-sg2042-pisces-v1-3-f0466c2bda53@iscas.ac.cn>


--cfu7qlys4bwye75e
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 03/12] clocksource/drivers/sg2042: Add the SG2042 shared
 timer driver
MIME-Version: 1.0

Hello,

On Wed, Dec 16, 2026 at 08:45:36PM +0800, Han Gao wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> provides of_device_id.
<linux/mod_devicetable.h> provides many more *_device_id that you don't
need in this driver and thus introduces unneeded and unwanted build
dependencies. Please drop <linux/mod_devicetable.h>.

> [...]
> +static struct platform_driver sg2042_timer_driver = {
> +	.probe = sg2042_timer_probe,
> +	.driver = {
> +		.name = "sg2042-timer",
> +		.of_match_table = sg2042_timer_of_match,
> +		.suppress_bind_attrs = true,

Is it usual for timer drivers to have .suppress_bind_attrs = true? If
not, a comment why this is needed would be awesome.

> +	},
> +};
> +builtin_platform_driver(sg2042_timer_driver);

Best regards
Uwe

--cfu7qlys4bwye75e
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslaFEACgkQj4D7WH0S
/k7XGgf/dNfLN8YnRSmzFlm3nooyNkIa8qrieG4SmX+jpjl0Ho/Wkmc/eo9sF9BL
rM2bsdmUgU33fT0B976RLXq5nolDf3TNuUKQ5mnuzrN/KrUWe2rR6bG7K8yATFzq
nYfwmUCqpgnbrIrTFwbby8EaeNH2EcgWF4z1OZ4aYLCGkfds5UayVCLSdqvVV+Vs
81l8+Ub6iqVpcAiNQYzrWp/2HBdVaxIEcyxPEv1Q7Jl9oWFAE+OCL05rTWn7j+fF
dFY7QIvXGMJAjJCh9qO+fPftE3rs99xlTJkdLyfvlmdtuBtjX6r8aFPjLk/xsi4n
aZgXueXN0oN6r5X7qx7ijiPk5/iEtg==
=bQit
-----END PGP SIGNATURE-----

--cfu7qlys4bwye75e--
