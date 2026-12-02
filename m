Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220798;
	b=Y9wxn20ocepx77jMK90AR4IUupLFvOBjn6ehqqrVakY0nIJBHJwITqN4z/oR+ok1FbUq
	 AxWgNR+nDONHfe+6d3eRis1qmwrkopXVwIZ4K0gaDlV/kfJ5XYy4N14SCiX1f6jCJJWG/
	 5ThRXkJm4Bh1AQALoWJssMxhikHSaxqNw8NzaokbAz/57oFrH98DLrO60X36jDieBYxbn
	 eDH0FHiC7NYt09+Irycv32d0GA5xS0KchuYKmJZGugeIbwAcZKQwJrVWvJNtmGR/+ieCK
	 QkdMaJ2g6/LbHC5nqO6LkjpQAzfIXF1xF16FiEbkGKOSMuXispAeNujD0Ro1X+fDLhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220798;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=atNMNhm/oLV2gE8eR8JUKQv6kspMKGy9NkTwDjj+41o=;
	b=MCpEXXQyOS/DotPDDBFC892bIrKvWK9m0c3C1mVsrPvLKiIHMQzr7UGjHmpXp1Mff4V0
	 HZj0edRqtzM3uSu5aOvn11YhXXgEGC/tLi83+ZxB75sCIM5Ru/zRorqqU0h8CJidJ0fBP
	 JLP9kpAlfDmQsPh1dGSpdvrSAW9F4HeEGWThuff+TayKoALbpNq0A9pLcCFo6ZF7tOU/g
	 CFVOsgzlN4G588ZE3vcwa1xq9oeM9qqw8nqRxaYE+XyvCp/aPn01375orKY6v6EN8v07b
	 tUpK2kOVoTpXG2GUseZRm/NUpqkoBK1kpGaL2h68MI/NFbKiFwdvl3QocsF6NRMFdxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I9lQD4UX;
	arc=none smtp.remote-ip=91.218.175.26
Received: from mta0.migadu.com (out-26.mta0.migadu.com [91.218.175.26])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C32606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 14:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I9lQD4UX
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YGieFcK32eELe9S5jDyzZh6f7dk81exvEpEnwEaSGy0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796220795; v=1; x=1796825595;
 b=I9lQD4UXIG+INsdUphojrdgKX0mSlZWV5FrhQEyC5NXXGm06Cg96P0rHhdhuLblrLCIAaFKn
 AC8cFb4puMJBc2KNxKeExloWIZK48k4Ajq+/bmnoIAf8WpoVTW0l9V32BkbM01ZzN8DdsmLvO3V
 B46ErTdve8oLQlDmfwrhDRk0=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 900fe808ef1d1d97;
	Wed, 02 Dec 2026 14:13:15 +0000
X-Mizu-Trace-ID: 900fe808ef1d1d97
X-Migadu-Flow: FLOW_OUT
Message-ID: <810544e0-8dcc-47f0-8ec3-c59f253da95a@linux.dev>
Date: Wed, 2 Dec 2026 14:13:14 +0000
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
Subject: Re: [PATCH net-next v7 6/6] ionic: Add .get_fec_stats ethtool handler
To: Eric Joyner <eric.joyner@amd.com>, netdev@vger.kernel.org
Cc: Brett Creeley <brett.creeley@amd.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, "Nikhil P. Rao" <nikhil.rao@amd.com>,
 Eric Dumazet <edumazet@kernel.org>
References: <20261130-ionic-get-fec-stats-v7-0-730c1672f561@amd.com>
 <20261130-ionic-get-fec-stats-v7-6-730c1672f561@amd.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261130-ionic-get-fec-stats-v7-6-730c1672f561@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 01/12/2026 06:48, Eric Joyner wrote:
> Reports FEC statistics totals and an 802.3ck FEC histogram. Per-lane
> counts currently aren't supported. Every counter reported here comes
> from the RS decoder, including fec_corrected_bits_total despite its
> name, and the only histogram format firmware produces is the 16-bin one
> from RS(544,514), so nothing is reported unless RS is the active FEC
> mode. The only devices whose firmware reports the histogram do not
> support RS(528,514), so RS on those devices is always RS(544,514).
> 
> These are physical port counters, so virtual functions are skipped the
> same way ionic_get_link_ext_stats() skips them, rather than reporting the
> port's counters as if they belonged to the VF.
> 
> The reporting of these statistics is gated by DEV_CAP_EXTRA_STATS and
> checks for IONIC_STAT_INVALID, since only the newest devices support
> reporting all of these stats. Older devices can only report some of the
> statistics or not at all, and so the output will properly exclude those
> unsupported statistics.
> 
> The firmware writes these counters by DMA while they are being read.
> Use READ_ONCE() to ensure that the IONIC_STAT_INVALID test and the store
> see the same value. Counters are still read one at a time, so the set
> reported can span more than one firmware update.
> 
> Co-developed-by: Nikhil P. Rao <nikhil.rao@amd.com>
> Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
> Signed-off-by: Eric Joyner <eric.joyner@amd.com>
> Signed-off-by: Brett Creeley <brett.creeley@amd.com>
> ---
>   .../net/ethernet/pensando/ionic/ionic_ethtool.c    | 86 ++++++++++++++++++++++
>   1 file changed, 86 insertions(+)
> 
> diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> index c25483134b93..8f316d1ed9f2 100644
> --- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> +++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> @@ -465,6 +465,91 @@ static int ionic_get_fecparam(struct net_device *netdev,
>   	return 0;
>   }
>   
> +#define IONIC_FEC_STAT(dst, src)			\
> +	do {						\
> +		__le64 __val = READ_ONCE(src);		\
> +							\
> +		if (__val != IONIC_STAT_INVALID)	\
> +			(dst) = le64_to_cpu(__val);	\
> +	} while (0)
> +
> +static const struct ethtool_fec_hist_range ionic_fec_hist_ranges[] = {
> +	{ 0, 0},
> +	{ 1, 1},
> +	{ 2, 2},
> +	{ 3, 3},
> +	{ 4, 4},
> +	{ 5, 5},
> +	{ 6, 6},
> +	{ 7, 7},
> +	{ 8, 8},
> +	{ 9, 9},
> +	{ 10, 10},
> +	{ 11, 11},
> +	{ 12, 12},
> +	{ 13, 13},
> +	{ 14, 14},
> +	{ 15, 15},
> +	{ 0, 0},
> +};
> +
> +static void
> +ionic_fill_fec_hist(const struct ionic_port_extra_stats *extra_stats,
> +		    struct ethtool_fec_hist *hist)
> +{
> +	int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(extra_stats->fec_codeword_error_bin); i++) {
> +		__le64 val = READ_ONCE(extra_stats->fec_codeword_error_bin[i]);
> +
> +		if (val == IONIC_STAT_INVALID)
> +			return;
> +
> +		hist->values[i].sum = le64_to_cpu(val);
> +	}
> +
> +	hist->ranges = ionic_fec_hist_ranges;
> +}
> +
> +static void ionic_get_fec_stats(struct net_device *netdev,
> +				struct ethtool_fec_stats *fec_stats,
> +				struct ethtool_fec_hist *hist)
> +{
> +	struct ionic_lif *lif = netdev_priv(netdev);
> +	struct ionic_port_info *port_info;
> +	u32 active_fec;
> +	u32 fec;
> +
> +	if (lif->ionic->pdev->is_virtfn)
> +		return;
> +
> +	if (test_bit(IONIC_LIF_F_FW_RESET, lif->state))
> +		return;
> +
> +	if (!(lif->ionic->ident.dev.capabilities &
> +	      cpu_to_le64(IONIC_DEV_CAP_EXTRA_STATS)))
> +		return;
> +
> +	port_info = lif->ionic->idev.port_info;
> +	if (!port_info) {
> +		netdev_err_once(netdev, "port_info not initialized\n");
> +		return;
> +	}
> +
> +	ionic_get_fec_modes(port_info, &fec, &active_fec);
> +	if (active_fec != ETHTOOL_FEC_RS)
> +		return;
> +
> +	IONIC_FEC_STAT(fec_stats->corrected_blocks.total,
> +		       port_info->extra_stats.rsfec_correctable_blocks);
> +	IONIC_FEC_STAT(fec_stats->uncorrectable_blocks.total,
> +		       port_info->extra_stats.rsfec_uncorrectable_blocks);
> +	IONIC_FEC_STAT(fec_stats->corrected_bits.total,
> +		       port_info->extra_stats.fec_corrected_bits_total);
> +
> +	ionic_fill_fec_hist(&port_info->extra_stats, hist);
> +}
> +
>   static int ionic_set_fecparam(struct net_device *netdev,
>   			      struct ethtool_fecparam *fec)
>   {
> @@ -1206,6 +1291,7 @@ static const struct ethtool_ops ionic_ethtool_ops = {
>   	.get_module_eeprom_by_page	= ionic_get_module_eeprom_by_page,
>   	.get_pauseparam		= ionic_get_pauseparam,
>   	.set_pauseparam		= ionic_set_pauseparam,
> +	.get_fec_stats		= ionic_get_fec_stats,
>   	.get_fecparam		= ionic_get_fecparam,
>   	.set_fecparam		= ionic_set_fecparam,
>   	.get_ts_info		= ionic_get_ts_info,
> 

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
