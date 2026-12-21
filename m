Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837661;
	b=S1IfFifYaavfCHgzUWIe50NhaN9Xfay/zr98+XNnKl0KeCciCPnn1vJJNAjvJJkeEz4L
	 JpPFHNwRGL5FqzhT65X9V/bo9Lc9Zv5hKyeS3tZ6rFF5mYwYbCpknkPJmtOEDHAN7c44I
	 YOy+qaOCCBuXxJ3ecAwfT90BguZj27kQNhJSJT3xPO+anVYV8jIhvgs1CVxlOXhoYrnj8
	 9wjp/1ojuAyegZUvS5NSlCejyLQrMlaNnzt3uUN0lyYJpFsYcT5A6JQvRgQtdujkuUk2i
	 sFtWZofckO5yppa9bSPPlZ1yI1+dfGxgt7/VpmOWiKWPI/LNiM1fkyNxBrIR3y6UXsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=o1WVkgAecCCS7+yNOvHA8k8pEv935n/qXYFOk49oYaY=;
	b=rmAJdU/o4SfrioJbROVFo5sIgp02aUB5iLa7sOHrnlBH7/tAKxJiXI4XkA+ZN0MFRYNX
	 0PajkcSRCe8iJx/WZTgawTwwU54HLopooFpW87xY1cHhkKt6uAFk5dbNA4L+152DFRGtX
	 KauSRTEyzFiIP1dYXQ4PD778X4Ox8FPrYM0ExEX9DFrYU3O1rgA+wSE+hdquhpLFQ1+gB
	 mWNpiZUQBO8i/7U5+43kfdhGYAwqPl4EVoXulmdnh5dJXvlhWhguK7IyCcJHwfkDp6TUn
	 2oxUYOa9/IwSs362aNo6DJusfLaalq3kSqN/Yah2FKqy6D3EKHz6yTuIigPsij68Hig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkzygUEN;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C93F8606A333
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C93F8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkzygUEN
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso33570605e9.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 23:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797837659; x=1798442459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o1WVkgAecCCS7+yNOvHA8k8pEv935n/qXYFOk49oYaY=;
        b=HkzygUENCnfN6o8fDBwhgBc+yShnvL9QQ8wXBI3StZRgOAMbht0B/85bD8vzqLPXbw
         pjrjVFVjewAOWT2qiCRJxuuqgOQ1qpGi/OnOFiiczNlaEj/Ufgfq6HPlr5RXW4MFBF5H
         jEfWV5aMWn49N0R7tEgxHAcb3z23166GMUgCmzXrQOqkBmb+rZYPYDG64zmlVRPVmjAd
         QpyhhjALgvPVCFaXOc/pjQAB2I/IgkVYikN/4UxwQuqtEq8roFWh4/yeRwtcqPWq7wa8
         L2AotFnUgOmdCtbT30n29AC9F2uTvTQ5FuZ0jvAVFVShPd21l8/X3S9xWCj8/rpVYtWu
         bFMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797837659; x=1798442459;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o1WVkgAecCCS7+yNOvHA8k8pEv935n/qXYFOk49oYaY=;
        b=u+6HobIfN/FJDdbv/7wH6O57IwkiO0q+uEP3+hozalfCPVofXjeptNtUgcHxYoD7FP
         VtN4IS45Rj9HxsOZqS7EZa4jojpQKHiNLr5h4D+m7BSmfIzqxRz0Ib9uX06AmJMD28CC
         xD4JIwu8nuL6eqx0ObFMerhHwgY6zJd0RwUm+3JeuzWetpoBRLgd4jv6LSE3wTkx3LME
         S/bXLVrYFdDIkU/G87psqw+IaOj//IZzi4BJr7tfvisIxOKcCGCtFMLTPSFAEOXnOCVs
         LEvHBJLduw3gX2bGisjuWhF3K17bNeLR0Jy9YOtrV4O94dzJ7EgG2J55xoHdIMhLDh3M
         vFGA==
X-Forwarded-Encrypted: i=1; AL+hErFeQiSnoA7HPU3EGBw+uDarVj1YH53Ty3oVeBPPqD0zkttCP1xOJGDefwL/zrbLPYdN6fttVgk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFdZvuK2PcTdGPQsUSwBMj0lHFzzMczuE4R46jW5ltPxiMlzqH
	IT6Ze41VmsU89x4hnWJca/ysf4nXDJK7xmMfMQroS8LKsCSEqOun+wwU
X-Gm-Gg: AZFdTZfWsjdG3vHC64B4sJq++2eqBq+09CCr6LAhDL8XERKoUF4iQmM5Z13oN/rIz5R
	5WYf2kG7TKOq8RVYUHny+GCqFq6EZ7ITJ3LiP5l+S0YjVYX9wqzMidnYsPeD4PE3K/UaQhDfaUG
	GiziwLMUyp/71XkCEzNUPult9BaL6bFeUaMgX0R24kMbxcUBSTkzICy5rl7yE7rKop81qaW+6NR
	dLhVle6yAzRzm8EdTkRn4uk/XzKbJCYMfCjdMzTWlYIqd1cdn3Wgl5fA17q3qai25V2fYLiHcAk
	8k3h/FtrKVZolX82tcaS8El/0znQVkaoZbdD/T9yeoz0sfQvN0Nke/gczJbATq6mEBS1TnaPcvK
	w7PkAhtV57Lthit5mdi29Ppf3DboF4V9zIHvxY1KEqxBpkCBIv9l4HHTXC8/NOTMiPzwVXMDlRv
	fZK7kGc7/PHlzS5yZCLVSXWZs5T8r7Wae1Vd3lOX8JmLOu0p1pvhqpD6l05MJgh0zCSYi9kIEGY
	Ype8CLMmRCB4nW4Xe6idJXpO5C83sbwZoJfyvOvnVgPg0lqkum3It0Zv1T1qZJmuTnLZa2VD6mI
	8qqS/QhyFttLrARSWqpwJZP5cXMWVoSX5oeCtRN14RQDD/mSpyKxpbM=
X-Received: by 2002:a05:600c:a085:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bdb256837fmr101736665e9.22.1797837658961;
        Sun, 20 Dec 2026 23:20:58 -0800 (PST)
Received: from pumpkin ([213.122.47.161])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm9122235e9.3.2026.12.20.23.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:20:58 -0800 (PST)
Date: Mon, 21 Dec 2026 07:20:56 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 mmyangfl@gmail.com, horms@kernel.org, linux@armlinux.org.uk,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 ming.xu@motor-comm.com, xiaolin.xu@motor-comm.com,
 jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com,
 sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com,
 mail@tioan.org
Subject: Re: [PATCH net-next v19 6/6] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
Message-ID: <20261221072056.67f5ae08@pumpkin>
In-Reply-To: <20261215064004.2133749-7-kyle.switch@motor-comm.com>
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
	<20261215064004.2133749-7-kyle.switch@motor-comm.com>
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

On Tue, 15 Dec 2026 14:40:04 +0800
Kyle Switch <kyle.switch@motor-comm.com> wrote:

> Add support for the Motorcomm YT922x family of Ethernet switches,
> which includes the YT9224 and YT9228. This patch only adds support
> for the YT9224; YT9228 is not supported yet.
> 
> This adds basic support for a working DSA switch, including
> .port_setup, .setup, .phylink_get_caps and .get_tag_protocol.
> Alongside the YT9224-specific additions, this touches shared yt921x
> code, so the blast radius on the existing YT921x path is called out
> below.
> 
> New functionality:
> - Add four dsa_switch_ops for the YT9224.
> - Implement a full phylink_mac_ops set (mac_config, mac_link_up,
>   mac_link_down, mac_select_pcs).
> - Add a new PCS driver in pcs-922x.c supporting SGMII, 1000BASE-X,
>   2500BASE-X and USXGMII.
> - Add two MDIO helpers, yt921x_intif_ext_read() and
>   yt921x_intif_ext_write().
> 
> Shared code changes (also used by the YT921x path):
> - Add YT921X_SPEED_5000 to the yt921x_speed enum and a SPEED_5000
>   case in ethtool_speed_to_yt921x().
> - Add an early return for YT9224 in yt921x_chip_detect(), skipping
>   the CHIP_MODE, EXTMODE.
...
> @@ -2254,6 +2260,11 @@ static void yt921x_dsa_teardown(struct dsa_switch *ds)
>  		yt921x_mbus_int_cleanup(priv);
>  }
>  
> +static bool yt921x_needs_extmode_check(u32 major)
> +{
> +	return (major == YT9224_MAJOR) ? false : true;

That shows a massive understanding of C

David
