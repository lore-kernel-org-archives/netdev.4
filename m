Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680311;
	b=REcNIOHtyM1tTkvi38ToucfUMFQkmaOMruLererjQ1j+/pQKl2GWB61qMjOt5qooAAgb
	 FK2LL6r0eUWddZ5UpNMfQVp2R2g9en0F69K1iEYLSTNek86KoDldMYc5N1pSKmmxz0Vys
	 E3qfCRhJe8KU9E2l8E3FJGlzMj3CtFU5OXB2vowjIa1bJssHadYabl/KSPv4qiX9J2mrW
	 BRgAn9/G+C+ays9x7jsvIghcaB6BQeUQOJMPC0wzQg1Fs4pNhjcvT4DgsBd2TvuVCMiRp
	 E2UFoaUi9Ms3IX52pkya6fwlputwlCikolyO3OaTEaH56m/hIyr9oF6kyQb3SJE6TVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680311;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2RsOnqnv2DqfrJRTdNNFA9+UTTHq99xHScZpMvXOr+A=;
	b=QHI/CY9YyuFvpmXqZc87Zy6VRtpcpewD6P8pQaO+3m5kfdN+0tWalHRcPnTRXqKtHMQW
	 bBfnse/7mKJgWUQwxXE9C6bafx7Sy1tA4tSTMl3DmZkYY7s0DlU5yAV1VOlbF04yQJHUN
	 1WlGrh2uyaM1FYngCQj5jytFATi1eVCstsnzrlb2J7u9m5dsGURENJC4j9ZiDXO+zjpuA
	 6umPiut22gjZMdfWr6kPoAVApfwNwGQuRukDRhXNCdbNCW3b0U4/+OhvEBT9VoufY0IjC
	 slckyLcPCRa/sBEo65QmK7XHizU2yE11KmdjJS/nDpC9eb9v8nFtuz38c+B3fVA0YDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OVV9JOnS;
	arc=none smtp.remote-ip=95.215.58.174
Received: from mta1.migadu.com (out-174.mta1.migadu.com [95.215.58.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35E6606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 21:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A35E6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OVV9JOnS
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0Vw141tKgXgc/XuZaQvxXSxHD26CXMAfXwGVH8YwAno=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796680308; v=1; x=1797285108;
 b=OVV9JOnSozZ6V4q7U2g5d2AW5ABLcMPmpUJtRjjVBVwkaCs5Snp/EndHQfT0vyNoOeVDeDt0
 ZF16qoXrXFGM+ZykZuzRR48rFwtZHkz/oonAX3rUzNeEpPq11NlCdtb3n/DUp9ZCW5TYkJVuRzP
 ACS8gU40pFlg3EMS6Vi32CCQ=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8676a90dd030eadf;
	Mon, 07 Dec 2026 21:51:48 +0000
X-Mizu-Trace-ID: 8676a90dd030eadf
X-Migadu-Flow: FLOW_OUT
Message-ID: <2a5d4b10-0b6d-46d5-8023-cd6321359d37@linux.dev>
Date: Mon, 7 Dec 2026 21:51:46 +0000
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
Subject: Re: [PATCH iwl-net v2] ice: fix slow signal rise on SDPs
To: Maciek Machnikowski <maciej.machnikowski@intel.com>,
 intel-wired-lan@lists.osuosl.org
Cc: maciek@machnikowski.net, netdev@vger.kernel.org,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
References: <20261207200637.151741-1-maciej.machnikowski@intel.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261207200637.151741-1-maciej.machnikowski@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 20:06, Maciek Machnikowski wrote:
> When an SDP (Software Definable Pin) is configured as a periodic output,
> the driver already sets PIN_DIR (output) and PIN_FUNC (routing the pin
> to the timer's AUX output) in GPIO_CTL, but leaves TRI_CTL cleared. Per
> the hardware definition, TRI_CTL (bit 5) is meaningful only for single
> ended GPIOs configured as output and driven high: 0b tristates the pin,
> 1b drives it high.
> 
> With TRI_CTL cleared, the pin is driven low but tristated instead of
> driven high, so the high level comes only from the pull-up and the
> rising edge is slow. A device that timestamps this signal sees the
> rising edge late. The measured delay was ~6 us, and it depends on the
> board and the load on the line. This adds an offset and jitter between
> the PHC and the device that consumes the signal. Examples are a second
> NIC using EXTTS, a DPLL input or a measurement instrument.
> 
> The problem was found during development, while validating periodic
> output signal quality with an oscilloscope. It was not found by static
> analysis.
> 
> To reproduce, enable a 1 PPS periodic output on one of the SDPs, e.g.:
> 
>    testptp -d /dev/ptpX -L <pin>,2
>    testptp -d /dev/ptpX -p 1000000000
> 
> and probe the pin with an oscilloscope. The rising edge is delayed by
> ~6 us.
> 
> Set TRI_CTL, the only missing bit, whenever the pin is configured as an
> output, so it is actively driven high. TRI_CTL has no effect while the
> pin is driven low, so it is safe to set it also when the periodic output
> is disabled. With this change the rising edge delay drops from ~6 us to
> ~50 ns. This has no effect on pins that are not single ended SDPs, such
> as the differential 1PPS output.
> 
> This change was tested on E835-CCQDA1 and E830-XXVDA2. It is firmware
> agnostic.
> 
> Fixes: 172db5f91d5f ("ice: add support for auxiliary input/output pins")
> Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
> Signed-off-by: Maciek Machnikowski <maciej.machnikowski@intel.com>
> ---
> v2:
> - always set TRI_CTL, also when disabling the output (Vadim)
> - add tested hardware to the commit message
> v1: https://lore.kernel.org/intel-wired-lan/20261201080620.149128-1-maciej.machnikowski@intel.com/
> 
>   drivers/net/ethernet/intel/ice/ice_hw_autogen.h | 1 +
>   drivers/net/ethernet/intel/ice/ice_ptp.c        | 3 ++-
>   2 files changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_hw_autogen.h b/drivers/net/ethernet/intel/ice/ice_hw_autogen.h
> index 082ad33c53dc..1d538a04196c 100644
> --- a/drivers/net/ethernet/intel/ice/ice_hw_autogen.h
> +++ b/drivers/net/ethernet/intel/ice/ice_hw_autogen.h
> @@ -154,6 +154,7 @@
>   #define GLGEN_CLKSTAT_SRC			0x000B826C
>   #define GLGEN_GPIO_CTL(_i)			(0x000880C8 + ((_i) * 4))
>   #define GLGEN_GPIO_CTL_PIN_DIR_M		BIT(4)
> +#define GLGEN_GPIO_CTL_TRI_CTL_M		BIT(5)
>   #define GLGEN_GPIO_CTL_PIN_FUNC_S		8
>   #define GLGEN_GPIO_CTL_PIN_FUNC_M		ICE_M(0xF, 8)
>   #define GLGEN_RSTAT				0x000B8188
> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
> index 30bc2d8aed9e..10ff28e0bf5a 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
> @@ -1761,7 +1761,8 @@ static int ice_ptp_write_perout(struct ice_hw *hw, unsigned int chan,
>   	wr32(hw, GLTSYN_AUX_OUT(chan, tmr_idx), val);
>   
>   	/* 4. write GPIO CTL reg */
> -	val = GLGEN_GPIO_CTL_PIN_DIR_M;
> +	/* TRI_CTL=1 drives SDPs high instead of tristating them */
> +	val = GLGEN_GPIO_CTL_PIN_DIR_M | GLGEN_GPIO_CTL_TRI_CTL_M;
>   	if (!!period)
>   		val |= FIELD_PREP(GLGEN_GPIO_CTL_PIN_FUNC_M,
>   				  8 + chan + (tmr_idx * 4));

Tested this patch on E835-CCQDA1 with Tektronix scope, can confirm that
rising edge now within 50ns, while without patch it was 5-6us.

Tested-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
