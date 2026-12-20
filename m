Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731903;
	b=dRylC0Nkswy2PiLoGJeOXC3sppRZujAUc/12udNyUL8q/OTkGKuQE7y42erKaj4ODc1e
	 c72ko2tUnep2+IQcGl90i60rdUEizaxhuc1yklMegoJofUVxaJDJBg7U6+epKPa1aSVOb
	 5T8DIuPyIrOA7cwN3JRbPeUra05gVlLKKlCkp7psJk6J35wwatBCBlIs6Em18knqvyvTt
	 ADoWkRSVhLw/+r9mDk24YNmI/4V8tXxGFtJOjmOpMZ0i1Rwef/zKtpsvUWV7BpdIuSm09
	 Fa+LtORPvuwdLeUAqxeUmtLX0drbHX4OhERK/T5uM9FAnjwI/WiLS5ASJep5B8qGqfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ps/JGSYNNG+nQMrC38xQscq/Wtp/r1ehe/yf+DnEdwU=;
	b=agc/C23AKAG4srIBDZl+LWmcI0X6QPBW776+C/HLNpZNj6jO0aDwV+zVxbyVrZbMWG2C
	 DXrLFwMVTBhM4vZwmvAAhf7TZpZaHyjmwZxEXEUxgONm4FBwCYbkpT6YFmt8Kp1XdUZAB
	 Nu2KdD+7SCe8JEYgrOSSUZy/zc4L95nyLLCiJFbW8LapWsGECSr2ZAY/jRfztPfYIp0wI
	 sRXAhsM5GcAVJ27Mmqj5som9Fb1F3tZCNwRbOBG4vpEOR2NcHSaTxvwsaqcZ0+gelAvK8
	 yuIjNM0hfLuYAlwQwUm+cRMztUrckpMHIpLjC4LGVK29Dl2q3ATVIth0m5FJzQAleBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LBsumMU0;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D4F606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D4F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LBsumMU0
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so2452421a12.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797731902; x=1798336702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ps/JGSYNNG+nQMrC38xQscq/Wtp/r1ehe/yf+DnEdwU=;
        b=LBsumMU0mOTSRFZRMp4lc8qY2XvwGJQ2FakWvhTib9bDlULy/p6fSlKttXu2jRmQbd
         IOc7jmdJ4+oOEVWk59jufLZsS+RPlifIFJF15rir1oN3TAEblz+sLobpsY9tlbm0CfxH
         40MlkRoug4P4N1buI4zZC0ZM5rs452FN28sIBhzPqt3uS8RdifJQu7BwLGxcVyLFYzhP
         D4dgiizKyHTwjeG74aDCOxmkZd9hLFaBZDAWV3cyim6wCLtCP7lufrqRd9RDufz5faC7
         23K5zeh6flnxI6d6D4xEZA4fS+WiX8UJGxsPPcU70+tMSi6wXW5S4mdKocT1/d4ZuzGK
         yyQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797731902; x=1798336702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ps/JGSYNNG+nQMrC38xQscq/Wtp/r1ehe/yf+DnEdwU=;
        b=ODIJ+rioZP6rz1eNar2AHntk8OGiojl4oVyDkUqBQAC03b0GWnMJTeiBJ2esfJpwig
         M5ysocQtuUUkuFDSnyJ6IMHbFYoXN5QCoZAJwQfaI+at3vqIxsaqmM2anKZ/7zZIGUIi
         uGE/h7pArsarWGQvTuEn7qxdmz2YaUpOFVwA9zeCsD/v4TLz8ygrMHRwuFESHSyizClL
         2mPoiXzxb5ynaoGQUiJKo6FXTWZdiBj8JwIl8FyukCLyDh5OlXbf8MPO3Z9iid811OCb
         R6vfOFzWfF6HhGwXAzxBxb4FPfDi+IWxt4y+onteT3xQC1c1jYVF9ssGdIKHuX7RwlWd
         pKdA==
X-Forwarded-Encrypted: i=1; AL+hErHvnO9CVQN/jPitCtYEr5AWzIfmNUv1yKiNUAOY/9F9fDW0yr7yxUWqBeBzImUokMcb+HVOoa4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF47SIfBlPjCnq4WHyTHKJRghlB07CAE5zSFPVrcjDHMMFVLdFM
	e13WHLQP0JZNOpZ3Q5fEhj1a7hkBaXTRsgAuZENIQumSrdNSYcCJji9xFv4W7wfepA==
X-Gm-Gg: AZFdTZeNtWOjcqE49KbMqZyYwulWXH0/tKKIaAI3uB5OqGTAjo6pumM2ikT3n7bXS7q
	b0BT+IBVEZkVsc6ELmYm/VwCpweAu6PdJCM3Y45A3yeqdorOM/wibml+u4p2whH9K21nrAX6f7P
	jAdvxq9jp9YXjnxZTRS+PMlz+n2Z5KuJwVc+pfCAqjX0jjEucSP1oxixtZtc37Lx4xAOhrS+ZfB
	kgExCrLcoZQrD7KCUiGYPP0GxaL3udlOpqdnYQh5Nn8BRrvoFt/Fn8Yhni2w6IpgcHEhGQWlmE6
	xHRmjUj7gJG3449W9igI6yTWPu7PYyQywpWRkYV/4W4gRpcE7ah3MANawco6ndNOuwgroxevJFy
	O5XgaBOnMMmpHkvQUQZmBMZZr4TJn805FRmoaM3V3Tpi4N9kxlhu0jtZfW4OX8q66SS6opV6sqz
	1E1mm273KNf49hIBBT8/dsIvkD/tjkHgQ6HcPNs8VBIzqX0mJmHV8ijkVAE9wsAxkV2AEkOO6mG
	G/kFv/QIVmMxTQY5egsYlj4PudX+KIvqT8dnTcG7YffWljCw/K4iILwXc+3PvipkjorjxKDPhNb
	LCOXIEHwmrR5gpdtXU08HqxNC4hBBVeMMEnpL9Kh/VwKnIZjOPpvbPt3ncnSqAkMC1Wd7Pje3yf
	W92iLBiw5lumeAZPZEcFuJkV2oPphexd4EUBih5g=
X-Received: by 2002:a05:6a21:3291:b0:42e:2ca5:8bbb with SMTP id adf61e73a8af0-42e2ca58fb3mr257799637.51.1797731902188;
        Sat, 19 Dec 2026 17:58:22 -0800 (PST)
Received: from cantal.lan ([58.136.75.69])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d153851sm2469360a12.19.2026.12.19.17.58.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:58:21 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	zxyan0222@gmail.com,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	rohan.g.thomas@altera.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v2 2/3] net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt handler
Date: Sun, 20 Dec 2026 08:58:15 +0700
Message-ID: <20261220015815.1754035-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179772744516.3147.10897384623152776659@kernel.org>
References: <895f5d21fd82e348787a37c901bf5d3cd098f873.1797505982.git.jjc@jclark.com> <179772744516.3147.10897384623152776659@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> [Severity: Medium]
> Does the locking actually enforce the exclusion this comment describes?
[...]
> Is something else expected to keep STMMAC_FLAG_EXT_SNAPSHOT_EN and PTP_ACR
> stable while dwxgmac2_timestamp_status() drains the snapshot FIFO?

No, nothing else keeps STMMAC_FLAG_EXT_SNAPSHOT_EN and PTP_ACR stable
while the snapshots are read. As with 1/3, this is the same bug in how
stmmac_enable() switches channels on and off, so I think it is better
done as a separate patch.

James
