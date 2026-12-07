Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657783;
	b=km0mt+jAE/5Q8y5ZX7l4OX1lGe/O3pypge11o1XoWXJNX0CWwcE56x528G+vCfNZlY5Q
	 svUmaOa4cuWQ7gmiYfKlYAe1CYmt0m83m5LMGePakpeSU9FA45Oo5UJ0UfL/X62bN7pv7
	 u6uC+F+bOrrgMcLu/bX/U+s98anU9UBpcjbSdgucSY7JbbbbFU56Zcwn62nk1DgNr4ZJy
	 zcsdxODuHwAlgI11ARiT0qH5lfUFNdvc0k2dlJGSZNfEExiXGvgLy2462Wz+Y5U75xIbX
	 U2TJ0IyuIW+kK5sW6cd+31ggcspupJ0QWP7MNPLuzEAA9Ah6mQ0JfQeHeXPCrvrcuAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=G+reeHtmqZQy8Wq+a9L5sYUM9li45EDkOAizhbqI4lg=;
	b=j3OTgZ4ptdszPlx2/bEiLF6Rxb2Y7TijtPuU5EmcyHn6r6LnM5SoqTV4wun9w9sM8AOO
	 WCaIY1OLhqu2CH3sO2BXn6/eIt6kbx6n9PBKN/e8Ts+vsJaGYk0Mnr0Abj2JWoxRmEcck
	 +7YdxIyKADu2wqAFAr91d9BRN/6T/oioGTtl/erFDoKLwmAljxkUxNWI8G3Ok/fFAbk/H
	 TAuTJ71XZhN3rvw83s/dg0//WH0phvHLXxzLLHzqJP0izob0udL+NsssG5p7eYp84QA8u
	 ajV1irrKtbBH0rCuNCRjWnyUTzpcta3uAsesztpFOfis1hTRuqQQgQ2rh93LVzuWk+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=ThiE7oay;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F61E606A33D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 15:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F61E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=ThiE7oay
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8633b750a12so1708960a34.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 07:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1796657781; x=1797262581; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+reeHtmqZQy8Wq+a9L5sYUM9li45EDkOAizhbqI4lg=;
        b=ThiE7oaytLy+gOchOrjz6kszWl5quakFep7Qs7Ha+xOZHUlDvtch6ToaZtUZplwJzR
         ABCINmLGEJ9zr3562qAHFQsIX5KTNYDQrMDS5eo0CqzSqgpI8+Ii48O4GQ8olAdtm5Rl
         cZcV3Q4HicE/NYFR2jycauOTVrjTvkIzV25Do=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657781; x=1797262581;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+reeHtmqZQy8Wq+a9L5sYUM9li45EDkOAizhbqI4lg=;
        b=RYyWHkxnTJU3cdA8KhETBlPokn+U2tmLVFRKwBaieGtCFrs/pReEYrQwN5juSFCArm
         KT7KL5LU0r7VH3A3/0OwwLC/tVT/4yy+FS1H979w0t4HNFfxxa+ijbL81agdPLBdPXGL
         X97EaM/znI6mcAIfH6RF/8siFPlnQU9KQlJO/bI2xuh6ipQ3vYVDhhT+5hy0jze2pIq6
         zTmlgf3kA4pNjq0dYMcrag2E3db7c4crB6XmNun23WoOlhYY8fX/4WQmjI8zcTTDM32B
         Ohy9Ka88L7tlS6ZQfHC92asHv9LszMFNXv8ioeoBOuv6O+sOcHl4J5yqeM6IPhM5z6ZW
         28Lg==
X-Gm-Message-State: APuU4Z8aImfNzkNrVQOdQ5ZJPEGgq9FDuvsPVL25DE0NbOR7b0gs0DnG
	s7dR9mXtZbfoyaCzxGkD/gF/AzJx44RpwZaCJPYzoLas+nRCYIxTOjH3Vt2STQ0q8Q==
X-Gm-Gg: AZFdTZfZ6YON3ZGPHD8bGP0zAQU3bc0zz7p+9a8mTx6jI5ITgzag5IC3pVOIZ8BxhDv
	ZmKhGMifGsioWNTd5vo6Rh8l3KI6x9NrR38AzwW+MiyLVfjoTCvmXKSpK1l1gSkCOYNUrgYxj/o
	YoM6or8L70osDIJxtg7xFHj59LqRZVxHej8CzhauIA2aMUn1CosuiLWUdAdwfRwvnQCnTNwTfvJ
	nN2xvdhZoIMh2MJz44EZXU99oSIbKNTTdVf0huJk3LHEmrFE/pZ+wuH7jws4Z/rCZCT1EIkTMH1
	h9y7ov+EaMgmM1Se5zp6jPbhqNW7F8+UFRW9moJE0hgHg+9Wzncsfbnr5ZO88aYtjUs5kRPwYPv
	i5kaiPTaXuFwjjH4Y1UEKuA3tQ1BcmV0/opXQVCHWkIArYs0vl7E+MPCZx2Zg1iyna77GWNRrSD
	jDNPUtwSpmIcQqUn9RnzbGOz0Kl3BAgtwNUSqDaAwnEcBsVsuuGryJK86h4N8PP/M3hI1Qyc0WQ
	6xuJF1KHXrfrTvObFbfBxzbzzCHkCwvTE1r05Fs0VEkM4JVDLSolWMSoDfLDQbWDf+r4g354MrA
	4NMvyD7lD2iw6q4GYVBpO3VpcQ==
X-Received: by 2002:a05:6830:a8b:b0:863:959c:7994 with SMTP id 46e09a7af769-863f89152dbmr10034166a34.1.1796657780990;
        Mon, 07 Dec 2026 07:36:20 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id 46e09a7af769-863f81e6241sm11205127a34.4.2026.12.07.07.36.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:36:20 -0800 (PST)
Message-ID: <8c26d851-0ae7-466e-9e89-3b54b0559b0a@ieee.org>
Date: Mon, 7 Dec 2026 09:36:18 -0600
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
Subject: Re: [PATCH 00/16] net: ipa: ipa2 support
To: Nickolay Goppen <setotau@mainlining.org>, Alex Elder <elder@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, Sireesh Kodali <sireeshkodali1@gmail.com>,
 Vladimir Lypak <vladimir.lypak@gmail.com>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 6:46 AM, Nickolay Goppen wrote:
> This series adds support for ipa2 to the existing ipa driver
> It's a modernized version of this series:
> https://lore.kernel.org/netdev/09719f6e-a886-68b8-3fb9-cc0a92db41af@ieee.org/T/

Looking at my feedback in 2021, it seemed fairly positive and
encouraging.

I have not really reviewed the current series at this point.

The project to provide upstream support for IPA began in early
2019.  We (I) began with downstream IPA code, and evolved it (for
close to a year) to make it possible to even consider sending it
out for upstream review.  As part of that refactoring process, it
became clear that many, many things were obviously wrong, or
inefficient, or hard to understand/read, and so on, so the actual
structure of the code changed fundamentally from what we started
with.  It originated with Qualcomm's downstream code, but it's
really a completely different driver now.

There was a conscious decision made when this upstream IPA code
project began to completely ignore anything prior to IPA v3.0.
The reason was that the BAM and GSI interfaces to the hardware
(used for pre-3.0 and 3.0+ versions of IPA, respectively) were
quite different, and trying to do both made the result considerably
harder, and would not permit making a lot of the cleanups and
optimizations that got made.  (In fact, IPA v3.5.1 was the first
version supported, and the earlier ones were sort of added but
I don't recall whether they really got tested.)

The other reason it was not considered was that, even in 2019,
BAM was "old" and was never going to be used for future versions
of IPA.  So including support for "ancient" hardware wasn't viewed
as necessary, or even worthwhile, given it might interfere with
the maintainability of the upstream code.

I'm actually very impressed that you have had success getting
this working at all.  I scanned through your changes, and
while they seem a bit simpler than what I would have expected,
you don't supply the kind of informative explanation of what
you're changing for me to want to even dig much deeper.

Patch 2, for example, seems to add an entirely new "ipa_dma"
abstraction, and I don't know how that differs from the
"gsi" structure that was there before.  That patch provides
absolutely no introductory text.

At this point though, I'm a little skeptical that this can be
done very cleanly, and even if you managed to do that, I'm
not going to spend much time trying to evaluate what you've
done without having better overviews of the nature of your
changes.

					-Alex


> Basic description:
> IPA v2.x is the older version of the IPA hardware found on Qualcomm
> SoCs. The biggest differences between v2.x and later versions are:
> - 32 bit hardware (the IPA microcontroler is 32 bit)
> - BAM (as opposed to GSI as a DMA transport)
> - Changes to the QMI init sequence (described in the commit message)
> 
> The fact that IPA v2.x are 32 bit only affects us directly in the table
> init code. However, its impact is felt in other parts of the code, as it
> changes the size of fields of various structs (e.g. in the commands that
> can be sent).
> 
> BAM support is already present in the mainline kernel, however it lacks
> two things:
> - Support for DMA metadata, to pass the size of the transaction from the
>    hardware to the dma client
> - Support for immediate commands, which are needed to pass commands from
>    the driver to the microcontroller
> 
> Separate patch series have been created to deal with these (linked in
> deps).
> 
> This patch series adds support for BAM as a transport by refactoring the
> current GSI code to create an abstract uniform API on top. This API
> allows the rest of the driver to handle DMA without worrying about the
> IPA version.
> 
> Testing:
> This series was tested on the sdm660-xiaomi-clover-plus
> (not in mainline yet).
> Pings are working, and web pages can be fetched using browser.
> 
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---
> Nickolay Goppen (16):
>        net: ipa: add IPA v2.x version definitions
>        net: ipa: refactor GSI code
>        net: ipa: add IPA v2.x register definitions
>        dmaengine: qcom: bam_dma: add the IPA BAM configuration
>        dt-bindings: dma: qcom,bam-dma: add IPA v2.x options
>        net: ipa: add support for using BAM as a DMA transport
>        net: ipa: add support for IPA v2.x commands and table init
>        net: ipa: add support for IPA v2.x endpoints
>        net: ipa: add support for IPA v2.x memory map
>        net: ipa: add support for IPA v2.x in the driver's QMI interface
>        net: ipa: add WAN filter rule handling
>        net: ipa: add support for IPA v2 microcontroller
>        net: ipa: add IPA v2.6L initialization sequence support
>        net: ipa: add hw config describing IPA v2.x hardware
>        dt-bindings: net: qcom,ipa: add support for MSM8953 and MSM8996 IPA
>        arm64: dts: qcom: sdm630: add IPA node
> 
>   .../devicetree/bindings/dma/qcom,bam-dma.yaml      |   22 +
>   .../devicetree/bindings/net/qcom,ipa.yaml          |   41 +-
>   arch/arm64/boot/dts/qcom/sdm630.dtsi               |   67 ++
>   drivers/dma/qcom/bam_dma.c                         |  221 ++--
>   drivers/net/ipa/Makefile                           |    8 +-
>   drivers/net/ipa/bam.c                              |  580 ++++++++++
>   drivers/net/ipa/data/ipa_data-v2.5.c               |  257 +++++
>   drivers/net/ipa/data/ipa_data-v2.6L.c              |  256 +++++
>   drivers/net/ipa/gsi.c                              |  319 +++---
>   drivers/net/ipa/gsi_reg.c                          |   12 +-
>   drivers/net/ipa/gsi_reg.h                          |    8 +-
>   drivers/net/ipa/ipa.h                              |   47 +-
>   drivers/net/ipa/ipa_cmd.c                          |  253 +++--
>   drivers/net/ipa/ipa_cmd.h                          |   31 +-
>   drivers/net/ipa/ipa_data.h                         |    3 +
>   drivers/net/ipa/{gsi.h => ipa_dma.h}               |  183 +++-
>   .../net/ipa/{gsi_private.h => ipa_dma_private.h}   |   61 +-
>   drivers/net/ipa/ipa_endpoint.c                     |  268 +++--
>   drivers/net/ipa/ipa_endpoint.h                     |    6 +-
>   drivers/net/ipa/ipa_gsi.c                          |   18 +-
>   drivers/net/ipa/ipa_gsi.h                          |   12 +-
>   drivers/net/ipa/ipa_interrupt.c                    |   22 +-
>   drivers/net/ipa/ipa_interrupt.h                    |   11 +
>   drivers/net/ipa/ipa_main.c                         |  111 +-
>   drivers/net/ipa/ipa_mem.c                          |  161 ++-
>   drivers/net/ipa/ipa_mem.h                          |    9 +
>   drivers/net/ipa/ipa_modem.c                        |    6 +
>   drivers/net/ipa/ipa_power.c                        |    4 +-
>   drivers/net/ipa/ipa_qmi.c                          |  426 +++++++-
>   drivers/net/ipa/ipa_qmi.h                          |   20 +
>   drivers/net/ipa/ipa_qmi_msg.c                      |  555 ++++++++++
>   drivers/net/ipa/ipa_qmi_msg.h                      |  156 ++-
>   drivers/net/ipa/ipa_reg.c                          |   33 +-
>   drivers/net/ipa/ipa_reg.h                          |    4 +
>   drivers/net/ipa/ipa_resource.c                     |    4 +
>   drivers/net/ipa/ipa_smp2p.c                        |   11 +-
>   drivers/net/ipa/ipa_sysfs.c                        |   28 +-
>   drivers/net/ipa/ipa_table.c                        | 1116 +++++++++++++++++++-
>   drivers/net/ipa/ipa_table.h                        |   21 +
>   drivers/net/ipa/{gsi_trans.c => ipa_trans.c}       |  185 ++--
>   drivers/net/ipa/{gsi_trans.h => ipa_trans.h}       |   89 +-
>   drivers/net/ipa/ipa_uc.c                           |  164 +--
>   drivers/net/ipa/ipa_uc.h                           |   11 +
>   drivers/net/ipa/ipa_version.h                      |   20 +
>   drivers/net/ipa/reg/ipa_reg-v2.5.c                 |  240 +++++
>   drivers/net/ipa/reg/ipa_reg-v2.6L.c                |  240 +++++
>   include/linux/dma/qcom_bam_dma.h                   |    4 +
>   47 files changed, 5519 insertions(+), 805 deletions(-)
> ---
> base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
> change-id: 20261207-qcom-ipa2-support-d798e3e9378e
> prerequisite-change-id: 20261201-qcom-bam-dmux-qmap-6879f7f485ff:v1
> prerequisite-patch-id: 71bdb8aa4d64bb86c63f2fe88794413dc18bd4fe
> prerequisite-patch-id: 5c9324904715cf9f0229848b1eb04d78f1b9e8f0
> prerequisite-patch-id: ee994a0a518d6ec629d3f643af49c15c946d142e
> prerequisite-change-id: 20261115-qcom-bam-dma-immediate-577133c77c2e:v2
> prerequisite-patch-id: 72656713837004f8457fcf036fb81f4a446a447f
> prerequisite-patch-id: 8e321a2a598c8dc92b28bce52b39b8cad42cd077
> 
> Best regards,
> --
> Nickolay Goppen <setotau@mainlining.org>

