Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571791;
	b=0wrVIhyK2w9FI3odCIAw6kEu6HygBgJpuNMMotzqWQxuIilGkfn7YtVp3zIgF0iqdJ2p
	 TzwejFFLxyUXKKp65VJEoPSE4loPmxn1jPqMyPIMp/yjfkDfQ6c76NtsjEDTVuUFLX1+N
	 N/vm2i3QRI2KQJadYbl/wS55jI590UhYCA8sVg6KkVF4fX08/3uRKG1L0g2Q42Q0DxnCA
	 nWOlzZkCMDWD1G8tqGVRw8cNAVlSLRMHQ4OV7rcA31F6GJF+dgM9bx2zmlVLvzbJBtcrp
	 fs2uYivOgoJMvvz5otrhER4QJikwcLMtfDCrtjaDDi7UhBTZtWsheWaIFKk0ZivVeWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571791;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=PV9JDfhQ0xvFLQFahBIFOHlWCqLg+4jMULONjEr9Bec=;
	b=3EfCINpBTOkGr4o/zGodYmSTMBakDGNFnnVNWiIFJwYsxXWpiHVd3UNnl8ti/5sW0QjR
	 wogluvtL+I7TzYkzy36RttclRovWC6x+oeZvDywflyYp2SavNIWsNzouW4N+uvQdCLBNo
	 q5+r8ZeYcO/u57L4LaU96VLMH5cSt4POTnJKYapb5qScvwot8oo9bKOt4pi0iFwKbZ8tz
	 2QwUatPPliVKIwwcQ6rNmpvn9Zzw+BI49ySwhiCQ0ct5INFVs9jIPEa9QSQrKriHmeoQK
	 GMy161ekzZQjqOMeW7tTtycThMIwfGK80r1hI4VdN2HP1/gWILIQB4b4dePn46nEEHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=wX0Bm2wz;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7CE606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 19:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D7CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=wX0Bm2wz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=PV9JDfhQ0xvFLQFahBIFOHlWCqLg+4jMULONjEr9Bec=; b=wX0Bm2wzcRuztb0k4ohUP5ZWrP
	4eBxgfsDE4LBq5xbL/xw3bNM8SFcHCE7Ph7a4VKl9hjax4Dmr73/8SISQyh0f70SFN2Ed1vzeE03i
	DiEbEA5obzqBHh8Yx+rK+Ao0+9LEQM20/qqVO6ODGkNpICCpAdGTn5TKACBhJUDnqYoE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xicgB-007Uyn-0C; Tue, 29 Dec 2026 20:16:15 +0100
Date: Tue, 29 Dec 2026 20:16:14 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: Re: [PATCH iwl-net] e1000: fix RTL8201N 100 Mb/s detection on CE4100
Message-ID: <153132a2-fd3c-4760-a38a-f8a2b1899e73@lunn.ch>
References: <20261228-e1000-rtl8201n-100mbit-v1-1-824037771309@telaak.dev>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228-e1000-rtl8201n-100mbit-v1-1-824037771309@telaak.dev>

On Mon, Dec 28, 2026 at 05:58:00PM -0500, Joseph Telaak wrote:
> e1000_config_mac_to_phy() reads the RTL8201N's BMCR into a u16 and
> tests it against RTL_PHY_CTRL_SPD_100, which is 0x200000. No bit of a
> 16-bit register matches, so the MAC is always forced to 10 Mb/s. When
> the PHY negotiates 100 Mb/s, the MAC and PHY disagree on the speed and
> no frame gets through, though the link is reported up at 10 Mb/s.
> 
> The RTL8201N updates the speed and duplex bits of BMCR with the
> negotiated result: it reads 0x3101 at 100 Mb/s full duplex, 0x3001 at
> 100 Mb/s half duplex and 0x1101 at 10 Mb/s full duplex. The duplex test
> already uses bit 8. Test bit 13 (BMCR_SPEED100) for the speed.
> 
> Tested on a CE4100 board with an RTL8201N: the link comes up at
> 100 Mb/s full duplex and passes traffic.
> 
> Fixes: 5377a4160bb6 ("e1000: Add support for the CE4100 reference platform")
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> ---
>  drivers/net/ethernet/intel/e1000/e1000_hw.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.h b/drivers/net/ethernet/intel/e1000/e1000_hw.h
> index 95cdd17134e5e..278233e3fded7 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_hw.h
> +++ b/drivers/net/ethernet/intel/e1000/e1000_hw.h
> @@ -2902,7 +2902,7 @@ struct e1000_host_command_info {
>  #define RTL8211B_PHY_ID    0x001CC910
>  #define RTL8201N_PHY_ID    0x8200
>  #define RTL_PHY_CTRL_FD    0x0100 /* Full duplex.0=half; 1=full */
> -#define RTL_PHY_CTRL_SPD_100    0x200000 /* Force 100Mb */
> +#define RTL_PHY_CTRL_SPD_100    0x2000 /* Speed.0=10Mb; 1=100Mb */

I know these old intel drivers like to be a world of their own, but
can you try using the defines from mii.h. That will avoid silly errors
like this.

    Andrew

---
pw-bot: cr
