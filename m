Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229005;
	b=rovQsQwJ9gMlb1PTD6TfOhz6rz6cVD2/3chAcd1aOAlfmWv4Az94LRuIy+3Mph12khu8
	 EdRnzcBdoNk9L9VE6q/gYNpuI+xJHIhVvLrHzpBBhTjEtxW44gijIZW2r0LIDdhYdN0YR
	 xUfoOqcl5ALtgZW81zonMPLbspfXPTpqZ58uZXnDlqTGPa5OwzIA9gicEw6YPkLAXKr4i
	 elHGex6vW/ncyDyekd841ti42rvxU1UTxcZQXJiT4U9umhtLpDcc7JfJlFZblTpgU49MY
	 tjWv16mWPVJX4EpWmtZ5G2s+srcHdsvLisFyVfQ9j0RQ1ia78l3XJ/RowUbF66h1QXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229005;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=GmRfX48jZ8huMtPIwV+hShhH0TKHAT6tjzKvUsEjPJk=;
	b=JR7u8vNtM1r/lSPMbKQmsCYx0fxc9MrfSU+wQEYA1fLKpO89iCZhpiKU8sxf3SgODBhA
	 ZT3FRXrly+BCDJlQU+xAG6KPcSBpJPTleSQsvyPL0w9kKPb27nSP2aI0aU8nS65EcePz9
	 8EoZVjHsJscZuQQxxYwKe+jxy2fg9jHSulIzbggg145Yugciq8hXsj0xqwrzo8bh5/NWv
	 ovvgtP822jQPYhePkBpgtoKrGMbfp1hTl9q5SjhbKh3laulUXGO2HzGQMc+ySMoSa+zsL
	 4Fh+r9UvPREpplnRs83rfE59rG46k388b01/oX4GBuXdJbjVQAteoRcwEom/FZMUiRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b="SNFcIPC/";
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45807606A323
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 16:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45807606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=SNFcIPC/
Received: from [141.14.220.44] (g44.guest.molgen.mpg.de [141.14.220.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 60C404C2F40105;
	Wed, 02 Dec 2026 17:28:58 +0100 (CET)
Message-ID: <2dbb9aa8-0194-46db-ba48-30beaeda4e4c@molgen.mpg.de>
Date: Wed, 2 Dec 2026 17:28:55 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] e1000e: add Dell Pro 14 systems to disable K1 list
To: ChunAn Wu <an.wu@canonical.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
References: <20261202021543.119996-1-an.wu@canonical.com>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20261202021543.119996-1-an.wu@canonical.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1796228939; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=GmRfX48jZ8huMtPIwV+hShhH0TKHAT6tjzKvUsEjPJk=; 
	b=SNFcIPC/RDpxyBRZS7l7rcurh+p8F6eF9EK/BvudLeCkkeRFNZapzUM8j2oN/cI3fbIbsyePblo0
	wzQJ+Hb/Pt8klQ5cg5MivSKoVlG9EqdG7RT3BStQRaH/L+IrDVIWmBtKvCHiBE2w8rG4UPAmxbfmGh
	ciNZRRPGu8XrceaSNucNBeUhtbYD9rk/4b1qsKugJknFuoP74HAZ43APqPy5+z0vQmJmbH3uOCaZu6
	fMddtObTlF3sFkoz9ybOqL0oss2QiztsxglHCQOn2Q43icdiPAQuwE3V3tTJqwmUpUuCQhyJzjSTPd
	/VzE0/99qwbE8Dre+KHzj8ftVzjg8NOA==

Dear ChunAn,


Thank you for your patch.

Am 02.12.26 um 03:15 schrieb ChunAn Wu:
> On Dell Pro 5 14 P514270 (Nova Lake, I219-LM [8086:57b9]) the link

Please mention the firmware version.

> comes up normally when the cable is connected before boot, but when the
> cable is plugged in after the system has booted, link-up is first
> reported as "1000 Mbps Half Duplex", the link drops immediately and
> comes back as "1000 Mbps Full Duplex", and the port does not get an IP
> address by DHCP.

Above is the problem description. But nothing says, what is done. Please 
mention K1, and why it fixes things – Canonical and Dell have some kind 
of partnership I believe –, if Dell plans on fixing this.

Lastly, please list the devices, and please also mention how much power 
consumption increases.

> Signed-off-by: ChunAn Wu <an.wu@canonical.com>
> ---
>   drivers/net/ethernet/intel/e1000e/netdev.c | 21 +++++++++++++++++++++
>   1 file changed, 21 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
> index 6f85dab5c55c..7d50cbe5f249 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -67,6 +67,27 @@ static const struct dmi_system_id disable_k1_list[] = {
>   			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 16 Plus PB16250"),
>   		},
>   	},
> +	{
> +		.ident = "Dell Pro 5 14 P514270",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 14 P514270"),
> +		},
> +	},
> +	{
> +		.ident = "Dell Pro 7 14 2-in-1 P704270",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 14 2-in-1 P704270"),
> +		},
> +	},
> +	{
> +		.ident = "Dell Pro Precision 5 14S PW514270",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 14S PW514270"),
> +		},
> +	},
>   	{
>   		.ident = "Lenovo ThinkPad P14s Gen 5",
>   		.matches = {

The diff looks good.


Kind regards,

Paul
