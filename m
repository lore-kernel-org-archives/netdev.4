Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964115;
	b=q7MoRpvpfcwmXndOWmEQt74YgUS7ut80smylb453LEMIIO7DaiO7KAs3MFIBvlJcO0vg
	 4hVeUKuMM/OgRvw1R0gj4o4OlI4NJrcKelwRHpoTFsdk36PkhSN/+BXoESKJ0QcbeBe4J
	 Dlhkvkn6kndIg/o6lbbO2KkLQOZLeIlX5aZJYmMCSvJoNbDDSPcFThZJoEEeVCSwx68EY
	 03a4DNw9LZxc0Nh/NEy0XjR95P60Mmxfcdp5tutrmnjDF/RMJvZVrWh9JwvOzfwQVFLiI
	 BzmoVyattpv4BNBSASxjwlGtwCSZ2d3yVvPMT78CUu3YnwP8oDpWrlRctaSWMKX6RwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HaEvejjBOL1g4T17Q1XPGrNQ/XlfoghmozP1Hylmy2I=;
	b=1As++9fLG3TEHZwRgdgJs8KnWpdCz6qQqljbyqPoX2+6bkyxxQ73/dJiVwZA5zqnuAyH
	 B3z06wR1ySf+leEPrbGBYW693CSa6hqWYAipVKknxBOJLclT+B1KsUg9RmGFnQ4o4D1qP
	 lHbq48wUhn+w+kr9UWOEFaQTJNilCEIbEQIrLxfHoWmniSfUhqzElzZ0oAdaFmyJmWNbt
	 qZtED/8xEUQ1NUoqxxgAkE5KHO6piwit2S9KM8qbHkb03ZzYi6yCax2W5sJSTQxPbfhcQ
	 FvyLFZo6BImEXObATXEU+wIfn7aLk/QzwMSO/aMa1pTrlolRCXZBH9btd01fUHdr7BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCt+c4sJ;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB04606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB04606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCt+c4sJ
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0621eec70so3953995ad.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964114; x=1797568914; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HaEvejjBOL1g4T17Q1XPGrNQ/XlfoghmozP1Hylmy2I=;
        b=fCt+c4sJFLWFy80MOr3FqJPkFqwRCxeviYoEvjext2uv4GeiDpzZ1tXUYLLGJmAn2/
         sJw+PZJK71m82QyzAzkb/OcLtQ3pInlb00eTd31ymYQrzBZH+86i3/mHA9siW5S0lYCP
         9vEZzRJX1mgJWNz14KpU2wsvrjfMZjrNuo4Lyu/HKblBOfwnSUEbMSef/cdwrCmlK4xQ
         LvnSptdXeM0MIPjWt/ddfuPVRD9kkddTp6dy3AVbZx+6fG1lB+ASWAVjriRdPZ/Lp58N
         HCirMNqnqi3QWEMtxh9THIpWZ/zgG/EdfoUV7UuX8FSaN2ixtEvTs4Wz1X+bcpof68R8
         Q4vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964114; x=1797568914;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HaEvejjBOL1g4T17Q1XPGrNQ/XlfoghmozP1Hylmy2I=;
        b=jIm8QWKd+wh0WKGTlC+RH4hA+ff38yixCHHyW71zd/sYKxv8v0wbYWNPzy+491dbsy
         WRp4nO1ngy9jf84+rrJoV9NEYVKZvz5J+6xVqDpC+LuXqfRdTVJhDNUgLlAJ+xW7IAaB
         d3oWmxxqTzrqFlBNAb/QIkllYnj3hS3NcTbe4C7JdOtjeonM6JJhRncc2aa5y0Bay3fz
         HJeU/4mM2ZOOe31CeD4phoRIqJ/p7KMQ8ryy+u2mLJpXFF4KwuchFsR62nn/WXyLIF2S
         +888ZfZB9HuVIJFPsTPIlJTCerRDqxsHJOh5fe/y+MV6do2SWwdXM4rWyIxWfYo8pur0
         rdmA==
X-Gm-Message-State: AB4q+uFJDqog58lfcaBV9HczqjxvnOmkk/QBb0y+uHYZqRztShqiwJOi
	AVonIxof8E55lKSx/+Q+Qhzxtk5ePv0Ky0PYPl68b4XxyDwq9T7a1CJ5G3Ye9w==
X-Gm-Gg: AZFdTZdSEVw6qU9FFSiNRh83TiFzmVYBauGSdOht2j5vx/zT0CGvKzuW7v9OpDRYDSn
	hjTnH1DcF7CSGEnKPxuEOISCvzmHQse3DU+AEHXl5y28plQw+wI2Ko3XAxYtScI7eP9BqyotBks
	MncmDPkmBRx+2rg357DC7+0pUUZ8wF1nIUTcL01bK6VC7y5991eEF2Nl0FGZcOh3nvsZvDXKlWO
	2I2M9MMls3nxEkoUPI+0xgIy49z3iXTS1R8ztZFFAPrTfElrUFfKe205RQzO+kZmuYBTfyRoeOb
	IKz1sCOQwEh5FG7G8+GvFxaNF3y8l/GY7H8cmqinUyQycEe+b2dLQS/bfUZzDV+vJcFrMYMx3/5
	dfA1Gqt3tspBRFMCYIuSmD73QYx+wq0XhLLI+BRELb13yzdcsz538yNwLBixkH74er2nYkgGZVt
	jvwI+gXZcvBPCYxcoy9AnYLb5XwnIWL706Mp8NskXhr3soLpL1ASvW6H/Vm1xc4nBF2ZSXIAxNQ
	4Kt41U/fZCStdvPvMGfiLS5prfR5BCvo7ZRyW7H/TZOZCxiVcYwWL2gK8fNhWDXtMUIgdGKtAq3
	Xl+/mGj1ICh1wh0cADPchWaI+tqGCtE/qfJ029x9
X-Received: by 2002:a17:903:fa3:b0:2ef:f37c:723 with SMTP id d9443c01a7336-2f47b8f115amr15828665ad.9.1796964114220;
        Thu, 10 Dec 2026 20:41:54 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990914sm6889895ad.27.2026.12.10.20.41.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:41:53 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH iwl-net] i40e: use 5000baseT in the 5G entry of i40e_speed_lut
Date: Fri, 11 Dec 2026 04:41:50 +0000
Message-ID: <179696411016.2227244.2956736642707435260@gmail.com>
In-Reply-To: <179682517631.1752025.8370989447810280025@gmail.com>
References: <179682517631.1752025.8370989447810280025@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

(Resending to the lists as plain text; my earlier reply was rejected
by the lists for containing HTML. Sorry for the noise.)

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
  from existing bug fixes and looks for other code with a similar bug
  pattern. The report was then confirmed by reading the code: the
  SPEED_5000 row of i40e_speed_lut in i40e_speed_to_link_speed() tests
  the 2500baseT_Full bit, while the rest of i40e_ethtool.c uses
  5000baseT_Full for the 5G link modes.

- Whether it was triggered: no, it has not been reproduced at runtime.
  The report is based on code inspection only.

- Testing: compile-tested only (x86_64 allmodconfig). It was not tested
  on real hardware.

Thanks,
Alex
