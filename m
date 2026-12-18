Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632723;
	b=rOepPME5ctmLFrls2Fe6cTo51Qi4TNG/rCR7CQtZDLYUSPLRcQWBgEejnlMe2B5PBDmk
	 2lISVTKV3NOPfqf/h9NttQdPp1IFvfwi4NpI8szRk0ckSPMIZt1tuvbfO6rg7oNkRx7GP
	 85RL6MYgN118W5KLJzTwyn8AgYf8Mqf9CdMG5FsGTjk5VYDuVbdBXlsDOK/Zw1g9xRohU
	 Ajc+ueUKCEZYFHKl3Tz8SFxI74lwRM0KSF6LyZ7ZCnT4Xyy9kbZ9cpog+ZP/E8TYHFRoE
	 WjcC5zXE4Q+03zJSGoaBR+3byu6UriVcExeuLwQnvADWn+l4Ca+ICShfg07kAKk8p6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
	b=yY2cDcHBsdHsJjcrmXdAExO4SM4cwavT2AS3vkGfCAwqklltBlgurj3+IrBsjFQKB6tb
	 jfXF65ZXZK4v+TZDl/U8ywkxYjXcToVMv6U4E06PyMzWGKlIvIkinSLiJtdIf27S1QefD
	 L+CvXIHUN2mbLqLuh4GP0i82GawHr1AOnZaQ5EZEo8DofBUN2jep8KrBcwqM4eS28KZMX
	 8XDYta+W/GmSpl0DeiwAMLE9nvFvEGBhhOknWpYk6rzM3DFLRJO5W4jk6L1Nbi/rrILWb
	 mYp3Hn8Ifl98CmxmqDaMMIES638CAspul8ZbRsE4tOD/CoFn9c7/2yJ3PJL4traSFLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KoxC6B5e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C357606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 22:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C357606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KoxC6B5e
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71ba0a93dc4so158144eaf.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 14:25:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632721; cv=none;
        d=google.com; s=arc-20260327;
        b=MPBBQNRqDHzBvOfNGRU3rQI5UqTb4Kg48oHXfbtS+VcllAgYMbOAyQOAUVvpb+vLO+
         DP0Ep47pc5OXz4P8LsaNZBD3oihPQa5eWDE1nrPA758BrVpeboGEnQsJQqpuGZAb3UCI
         wfidmCqybyfZ/VHqBbdRA1GVs0npYZIWrRfY2RCUecEMqd4z9/IwxnFT0ygfy1ErXxz4
         zDY0LOLlhoRNQ5Abm6F7Q3OwfkFtcwpn9X7emWbVcMDeHX1W2Okytm27LgMXDbb+CBva
         4xVrkrr4r4vwqkIE3n7AmCk58FyHYVKGnEvN9CZnYrYDsQdwkdKDFj5HcRYYuw21yjsj
         AXow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
        fh=F5s7EG0OtX6O3n5HfshqoPMnHGJIxg9jmrhg0NKYlOY=;
        b=fZgLdTYNd3aRf6Tm1PQuQmgASRPi8XDijiuXaQ3b9WqLD3t0gzEdsRrGARGy9z/NzU
         5ZH9TwjgqUCMEat1Jn8zYyAQxJ16s3hVdXdvJxRhZ8Hbbsnp3Yh0oVp05H9hhQuzbjyG
         FTce/fhDShFsAX3u3LM8sOgA53Qec2LepSHgWe10k9ueBpoF1SOtXltYna7fX7E8myhL
         Wip0ROGyfBsuJwDXpgWrCyOURfZVGJp/qU/Ih0a6xjEVj4v+eePQKDp2V30YiYsMvDjN
         d2ASaUXBTFnMydnA8aHmZydlJR+k4XRR/AAsNpVoyIPjgBPAlp/8+LnRyM6xVjOmCXp1
         qvRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632721; x=1798237521; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
        b=KoxC6B5eEJJ5DOO+J48ZvgGDlJgNvlitZ+uq1/hTSf8oZs9ZOg5gE4xfT0VngIC3K8
         fexfRkD07zuT6Clo+K6xT+2DrFQNzIG+D/qsq5Gg73i3OpralI0eXAvuqJVY+AQKjol7
         ZfiShtVZpn6jEFWvFASraFoatPSBP1ZnodoM0h5NwCWcq1EVz6UBWU3IAFToecZN6zFL
         A46yfZi3J9ZREmN5Yv9THrWxkTe37H3T3dPBCJiWXNzLKt85wPGmqYX8jGtpfNCa/Apr
         1lKZfzbT3jVJgj+K7dtR/RpeVLPR7+T/oZzkqAeR9Ut/nTWDHXilV29yBm3hWJnZYcBM
         M7cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632721; x=1798237521;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
        b=HVMje6XDgeTi4C6gq6/rHbGvrVobNjLGYtnOll6i/xBvopohch9Qf5CIfn1LYCXbgj
         EFQ7hDEHBmSQcQ8NW8dIqjBCaR73SKAGoEXWspM6gYU893I3Ri/PZ8yuruS4E0gQxe7G
         ULytSUrlTWmUOk0S9M9J8NLHgzzAMKx9s4i2kU6kTRFgOYPHVLfC0ycgz3ToZMt6L/oc
         mstFl2+BxfgUzzepSKzKvfCFtguF3ecvzVeSG9YC/CuCP4I98JY9WWPdnHmN5ktsa4OW
         mHZffe3EOrs0UykZ47zPwTlaN/AzpobVEexskkxXRXO8/9rGMTvTFgU5HPIMWqGR7EKB
         JgLA==
X-Forwarded-Encrypted: i=1; AL+hErHMEfuyD33K4QyefPiSrRDM3zaImJaZioWFGEik6AJNk+MNnDWVmG3wyXRK8yci+tfgypxDkFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFifHrqpEKZqyIrpD2kK0PJTd2BSQicw0JPN6Bd5tBv8Qu5oc18
	qxQFxO/o68txwGw1VpEyaA/JZs5uvC5Ry55P23qenwFHnF2uE7wy1WaFalW+9/MCCa1RSE5SzyM
	heznq+wIMSdIcum9t/s7eRfsfV3ALzK8=
X-Gm-Gg: AZFdTZcrY1aOj9Z+aFLJE1KLd7WW/KzdCinKUXHUc5qc+VZ8gb693/yv1nZr+MM5nIi
	pWEJCDIuApL34UcDA5I+nN+OLY5M5tsjqUatf9hSq+EAjeeuHMsy5vDRiGinmnyu3ps9RXvbuuI
	bXXZz4IB/aCsZZ5ah1NWIhva1vsJ/Olpq4d/UFCzUkyLCQkhumtd/5ayLLWD3OdoySVkmfkroB8
	1tGAKy1wXET9wV00s60G9X9UhwWEt0MQ0PrikVluAY6sZvYkP2VR1vZ5YqjCnFLBOkN+5pFI/gt
	siP3EYrV8m/MoXjMM0FGdIaPd2KM1mree9a81N1A0Ea1ShzPCqW8OzG0c9NlenEDTZTj7sn4HQa
	yg1LTyDpmxpev6UFBXyFFzv4PMQnMM4R/nAljlc6HOr+3Vp+JVnaStvhQfyjDa1omZeXaGWR6w2
	yJWAqnxfgEdDrUFOz7J+Q=
X-Received: by 2002:a05:6808:4c04:b0:567:de70:d493 with SMTP id
 5614622812f47-58542b0f978mr155930b6e.5.1797632721374; Fri, 18 Dec 2026
 14:25:21 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
In-Reply-To: <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:25:09 -0300
X-Gm-Features: Aa3M54pgFQZEQhcuMmnpJfFFDlSUxv4K2YxG-e7LzMrcgIiFqMAH072b9ymy5mA
Message-ID: <CAGSyskWYsHavC+328Xn8XJCgPb-3qxrBR8e_a7NdTvgYwe40CQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 4/4] selftests: netconsole: check that targets
 get distinct console names
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de, 
	printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:44=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Add a test which enables two targets whose names start with the same
> seven characters, reads the console_name of each and checks that
> /proc/consoles lists that console exactly once.
>
> It fails with the first patch of this series reverted, when the
> console is still called netcons_<target name>:
>
>     # ./netcons_console_name.sh
>     FAIL: /proc/consoles lists console netcons_q3GAf8B0 of target q3GAf8B=
_alpha 2 times
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
