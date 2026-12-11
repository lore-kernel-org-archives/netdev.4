Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797030639;
	b=Sr/YZQcxxCv9j2RDWYqleNoB4Ro4rxqWVVcrqVFswr28EyGTW2rb2hKzAphWzTKF7aE6
	 7NnzbQpaNTLsPY3EIpVOAs8XUtSD1zVmqJE/EToJtEuE49Dh6GMWUI1e5EBY2mj7lV3Ci
	 mtTxKNw8xrZtbF3eAbN7RtDqdJV4nTxEDu3E9XMC009XjIZLDZ7cWnoQcH+gW2BxWGlBI
	 IW/TYSvh4kfY9KhNXI1H81ha8ikG9Im6J0qdvv3L6RlkFl1q1fL9tpoTyzerCKqmcIVnx
	 qATuhh/s4osL7/nM8yTA71o0d+9PFBh98/wboZG+Z8C0QSj5jhhaP0cXGYmkQtFtTOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=;
	b=UQ3IcR9KUDB3i7c50rdjpjL7iLo3QNpSHBd6/TJr3pQXd9veJ3Z+UhKcrbe5xcHMoVv8
	 ekpyCzQKP2vQDfVX4oCs7mUG4P0oS+GYH6xv3kei+FcIyR9Li8/PIb7ITRtQtuhYjbP0V
	 hNr4uSgvOLmfId02n4GJZuYWPEm40ogCeaSOVKUpaKMoEHa/anR79puB41VUaccM9APTv
	 etucW5xXSTKQgo+xNhCTiBz0l7Hb6iGj8w/D47/XEsqcUkTd4WMLZUW8kDG4mE1HVzYvk
	 b0mwXqRsojLnfYUsyoCFd0Wdq8+Dumjuu2TUbs3UjnXPCVsbluWqPFC3gPyF+71x2NA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YESBGAxZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889A2606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 23:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 889A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YESBGAxZ
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67bee1f693bso864246d50.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 15:10:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797030637; cv=none;
        d=google.com; s=arc-20260327;
        b=IiLcfBEoDXK2Vr7nHsaXhGalfmW40YckULPF91ukxXBud9ogkPAPIxzNZ89GNp7DTR
         SSdcYArb6GpncMWCcVdqaaMibPOobq0f6aRtXFa6N/Szf619WRUAMuqCLOTcfh7Llc3x
         jRCz2vDXVA7JAXukxLGoXnzI22VBPS0MtzIhEdTUkUUI0u6e5nprVjtEFT7JLG40m3ob
         j1UQjrZunSRCIZKyHpM3VMuSnTHUq7GougXwuB2bGC2P0yNqFY7GkIAYAKLGOxNdEUZ6
         QK9PB3lXMyGzYWpQVlxFbA4cZDzZUC2AHs221axpJstjOpU62XWGaQc8b19uoCpABm2T
         Mxeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=;
        fh=7dNb1AjHuuq4gpniIXlO34HAMNscKswa85+C3Qp2E94=;
        b=JaBnB/zm6OB7wWvUoBXr7UfZXCZE5sx6Fet0K+rYZ3jMXDGeuNkfzJc9qubXifyvi/
         ia70vJ49O1B0m3xrcS74wAgvIo82Ku2rxGJNTQaWCVRy/yHLrbBITahjLO7tyfN3hOji
         SAE1Ws1xXXLI7f29W7slpYT6CrhBmLh6eZKqjxncla+bEAya3FxT8mN/OTT1UsBG1+GG
         h+ao53upxjPHlySIKotc8eueczpzEJ6ec3+McHY2xLbwhibizuuX2/DSkeicLWUdsklD
         nJ5WYtIqesZDcf7fyjjL8dHUyzkyvJAk+BvCV6wVZ8TfGdPjf0cN4jA861IFd9B1N3bW
         lYrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030637; x=1797635437; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=;
        b=YESBGAxZSHTh6vUCJNuyTGl8/1UUhFghoE857Z+8+5azBQqkKtoIy6Eya11ZwE9Mz1
         tG7nVO1ya+jYzuWKVaM2plRNtJeHB7vn/LypUlkIx9X24raMKcOPJu8TZZNU7FKWyVQM
         3K6epD59I37SdX5M4XQXp5sKlN+kfWXg6cFhYWoV530+Sxw5xcF+WAC4QxiH5ednQ/BZ
         yoX99yDKaHj4kL+wnl9AoOuqJKRJSQZmB8QawYmKixrcLhSRKS6Ikrv2BzKh360kuw5d
         k6GnUXALKMIX7WuYYFd88jZRm02HG9i2ir4uZKtiQbF8yNYuZJJgXSzJEGAgSgncXeq+
         qlfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030637; x=1797635437;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=;
        b=TDWGXnFN5drNIiT5WAocxJghuGYXOEHescetPa805QSmt2t/B1Cmncok+eJWOx6oqT
         FiIzFvWZaiNJY+biBu8/xIhuYvH/vsoHCzYCNCvimVrlqkELlWddgBmixshD7Yg/OEq8
         hrcdfQSc0syKmlrjqvy3gJ3oI8kUy+6q3kDUMDZPo7uOFNUcbQWTXB4DBwFodNsFnn4c
         d5mf6d14+hSgoapUXmBKHqYtFLNjVZXeQQiNDfARKaEmaukNZmTXKHg1R+kp9mtIS9O/
         rxemH9ppGoRSz5GCyn7n+vZmK+YxAx+HKMktdXFAt4Tvg0mNdndDMULFUq7+jLZ2IcEC
         ++Yw==
X-Forwarded-Encrypted: i=1; AL+hErEUm6AwfTpgGB8UD3juhip4bQECUMNesZlOPb9YE2b25K4wrKOfh+Xpp41sH/UfPL88IRNNDiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH39bXf01tVuLh1N8WIV9SEQeF03JCijT+Gw8VTMK0vK1C0PeN9
	Wj/SBlBLXD/ZoSRQytuq+3LxoUpCPgOAoRuP04oPqTDcyW9u+ZPjq5FL6SBUDPvWtg4yqGg4p4c
	t/ojntodrv0HUu4hAedVPJVr7p7WFmoY=
X-Gm-Gg: AZFdTZejzZ8uPcGpXtpKca5ppCSMPpblkdfUV27OO+CIjj+Yaj3oyYiOdWvsISuElty
	hmf2Q0a5FvuVUVS9Epn8rOGaCnmgM1v/SAwPTDtkCnNOHXaWwhV6jD3yGqRAxC0147z38iIJ95f
	M79J0bxzkI/ec8fAanWw5kyeFGERoJJvx5fAV+ZfGa9keoEDQ1AAubBm/WESJHfUxB1OQAoB482
	v/kbbb2dcSOhdki8or/uxsoGsdjDKmHQl2/CJNI9q1O+HX9oZ4i77j5dJDBpbi1kOO5XiDGtanB
	jUfIvtS3IfhQG0m7FX7MnPJhGDsE+vokuPElGO6ODoQSKLC0TFoN/5oBGSs/v8F1K6qTANyKUmD
	imDmZhhVAXmKzNTxAOEO9KBM4SGhYhxB8mSmbNGVYnhxNFAEq43BrzVTcqRNjnJ/NsGMGVkkg0o
	rufvLifPChnUM4MJsdj7HemzJ7iTSOfqgHFSMhMX1JcMzAGTrUmXBwW4Objm4R5932FUcrsXlxD
	TzYMS665Ycgzj732kJ/60O/NiQGHGaIlRvfVSWPmg==
X-Received: by 2002:a05:690e:400a:b0:67d:c05f:a36e with SMTP id
 956f58d0204a3-680500aa136mr2625149d50.17.1797030637424; Fri, 11 Dec 2026
 15:10:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 17:10:36 -0600
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261211-mt7620-dsa-rfc-draft-20261208-v3-2-f01d00695875@gmail.com>
References: <20261211-mt7620-dsa-rfc-draft-20261208-v3-0-f01d00695875@gmail.com>
 <20261211-mt7620-dsa-rfc-draft-20261208-v3-2-f01d00695875@gmail.com>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Fri, 11 Dec 2026 17:10:36 -0600
X-Gm-Features: Aa3M54r0-Sw7STmkjoXlr5AxW56DKvlqGyRfltH7GrKQXGC3fWITOjnbmwFlQKc
Message-ID: <CAKb52URSN8YK=PV0v=sDg3=v0JKYqCusiRqo--1SKgkeoD+quA@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v3 2/8] net: dsa: add a tagger for MediaTek
 DMA descriptor metadata
To: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	daniel@makrotopia.org, dqfext@gmail.com, SkyLake.Huang@mediatek.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	olteanv@gmail.com, willemb@google.com, horms@kernel.org, 
	chester.a.unal@arinc9.com, nbd@nbd.name, lorenzo@kernel.org, 
	andrew+netdev@lunn.ch, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, arinc.unal@arinc9.com, Landen.Chao@mediatek.com, 
	sean.wang@mediatek.com, p.zabel@pengutronix.de
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Please skip this revision. I checked the series against the older
prerequisite branch and missed commit 96a7c38bfe06, which assigned
tag protocol ID 38 to Renesas RZ/T2H ETHSW. Patch 2 therefore fails
to apply to current net-next.

I'll keep ID 38 for Renesas and use the next free ID for mtk-oob
in the reroll, rebased on the Ethernet v4 series.

Sorry for the trouble.

Gleb


On Fri, 11 Dec 2026 21:37:02 +0000, Gleb Pesin via B4 Relay
<devnull+dormancygrace.gmail.com@kernel.org> wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
>
> The MT7620 frame engine does not carry the switch port in the frame.
> The destination port map is written to the TX DMA descriptor and the
> source port is reported in the RX descriptor.
>
> Represent this as a tag protocol without an in-band header and without
> frame size overhead. On transmit the tagger attaches a per-port
> METADATA_HW_PORT_MUX destination, which the conduit driver translates
> into the descriptor field. On receive the conduit attaches the same
> kind of metadata and the DSA core dispatches on it before the tagger
> is consulted, so the tagger's receive hook only sees frames that
> arrived without metadata and drops them.
>
> Only the user port number crosses this interface. The DSA receive path
> resolves it on switch 0. Another conduit can translate different DMA
> descriptors to the same metadata if it uses the same port numbering and
> needs no additional tag information.
>
> The per-port destinations are allocated when the tagger is connected
> to a switch and released when it is disconnected. Each transmitted skb
> holds a reference, because netpoll can keep an skb beyond the RCU
> section it was tagged in.
>
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> ---
>  MAINTAINERS           |  1 +
>  include/net/dsa.h     |  2 ++
>  net/dsa/Kconfig       | 11 ++++++
>  net/dsa/Makefile      |  1 +
>  net/dsa/tag_mtk_oob.c | 96 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  5 files changed, 111 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index c139a1100dee..7f5e1033f336 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17244,6 +17244,7 @@ F:	drivers/net/dsa/mt7530-mdio.c
>  F:	drivers/net/dsa/mt7530-mmio.c
>  F:	drivers/net/dsa/mt7530.*
>  F:	net/dsa/tag_mtk.c
> +F:	net/dsa/tag_mtk_oob.c
>
>  MEDIATEK T7XX 5G WWAN MODEM DRIVER
>  M:	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> diff --git a/include/net/dsa.h b/include/net/dsa.h
> index 09f3043d57f0..edf44a6b73a6 100644
> --- a/include/net/dsa.h
> +++ b/include/net/dsa.h
> @@ -63,6 +63,7 @@ struct tc_action;
>  #define DSA_TAG_PROTO_MT7628_VALUE		35
>  #define DSA_TAG_PROTO_KS8995_VALUE		36
>  #define DSA_TAG_PROTO_LAN9645X_VALUE		37
> +#define DSA_TAG_PROTO_MTK_OOB_VALUE		38
>
>  enum dsa_tag_protocol {
>  	DSA_TAG_PROTO_NONE		= DSA_TAG_PROTO_NONE_VALUE,
> @@ -103,6 +104,7 @@ enum dsa_tag_protocol {
>  	DSA_TAG_PROTO_MT7628		= DSA_TAG_PROTO_MT7628_VALUE,
>  	DSA_TAG_PROTO_KS8995		= DSA_TAG_PROTO_KS8995_VALUE,
>  	DSA_TAG_PROTO_LAN9645X		= DSA_TAG_PROTO_LAN9645X_VALUE,
> +	DSA_TAG_PROTO_MTK_OOB		= DSA_TAG_PROTO_MTK_OOB_VALUE,
>  };
>
>  struct dsa_switch;
> diff --git a/net/dsa/Kconfig b/net/dsa/Kconfig
> index bdeb60af764b..fd5108dddf23 100644
> --- a/net/dsa/Kconfig
> +++ b/net/dsa/Kconfig
> @@ -185,6 +185,17 @@ config NET_DSA_TAG_QCA
>  	  Say Y or M if you want to enable support for tagging frames for
>  	  the Qualcomm Atheros QCA8K switches.
>
> +config NET_DSA_TAG_MTK_OOB
> +	tristate "Tag driver for MediaTek descriptor metadata"
> +	help
> +	  Say Y or M if you want to enable support for MediaTek switches
> +	  whose frame engine selects the destination port in the transmit
> +	  descriptor and reports the source port in the receive descriptor.
> +
> +	  The Ethernet conduit driver must exchange DSA hardware-port
> +	  metadata with the DMA descriptors in both directions. The metadata
> +	  identifies a user port on switch 0 and carries no switch index.
> +
>  config NET_DSA_TAG_RTL4_A
>  	tristate "Tag driver for Realtek 4 byte protocol A tags"
>  	help
> diff --git a/net/dsa/Makefile b/net/dsa/Makefile
> index 3cd53124448d..2ffd41adc937 100644
> --- a/net/dsa/Makefile
> +++ b/net/dsa/Makefile
> @@ -31,6 +31,7 @@ obj-$(CONFIG_NET_DSA_TAG_LAN9303) += tag_lan9303.o
>  obj-$(CONFIG_NET_DSA_TAG_LAN9645X) += tag_lan9645x.o
>  obj-$(CONFIG_NET_DSA_TAG_MT7628) += tag_mt7628.o
>  obj-$(CONFIG_NET_DSA_TAG_MTK) += tag_mtk.o
> +obj-$(CONFIG_NET_DSA_TAG_MTK_OOB) += tag_mtk_oob.o
>  obj-$(CONFIG_NET_DSA_TAG_MXL_862XX) += tag_mxl862xx.o
>  obj-$(CONFIG_NET_DSA_TAG_MXL_GSW1XX) += tag_mxl-gsw1xx.o
>  obj-$(CONFIG_NET_DSA_TAG_NETC) += tag_netc.o
> diff --git a/net/dsa/tag_mtk_oob.c b/net/dsa/tag_mtk_oob.c
> new file mode 100644
> index 000000000000..93d8f3ad3a01
> --- /dev/null
> +++ b/net/dsa/tag_mtk_oob.c
> @@ -0,0 +1,96 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/* MediaTek DMA descriptor metadata DSA tag support */
> +
> +#include <net/dst_metadata.h>
> +
> +#include "tag.h"
> +
> +#define MTK_OOB_NAME	"mtk-oob"
> +
> +struct mtk_oob_tagger_data {
> +	unsigned int num_ports;
> +	struct metadata_dst *meta[];
> +};
> +
> +static struct sk_buff *mtk_oob_xmit(struct sk_buff *skb,
> +				    struct net_device *dev)
> +{
> +	struct dsa_port *dp = dsa_user_to_port(dev);
> +	struct mtk_oob_tagger_data *data = dp->ds->tagger_data;
> +
> +	skb_dst_drop(skb);
> +	/* Take a reference: netpoll may hold the skb beyond the RCU section. */
> +	dst_hold(&data->meta[dp->index]->dst);
> +	skb_dst_set(skb, &data->meta[dp->index]->dst);
> +
> +	return skb;
> +}
> +
> +static struct sk_buff *mtk_oob_rcv(struct sk_buff *skb,
> +				   struct net_device *dev)
> +{
> +	dev_err_ratelimited(&dev->dev,
> +			    "RX frame arrived without hardware-port metadata\n");
> +	kfree_skb(skb);
> +	return NULL;
> +}
> +
> +static int mtk_oob_connect(struct dsa_switch *ds)
> +{
> +	struct mtk_oob_tagger_data *data;
> +	struct metadata_dst *md_dst;
> +	int port;
> +
> +	data = kzalloc(struct_size(data, meta, ds->num_ports), GFP_KERNEL);
> +	if (!data)
> +		return -ENOMEM;
> +
> +	data->num_ports = ds->num_ports;
> +	for (port = 0; port < ds->num_ports; port++) {
> +		md_dst = metadata_dst_alloc(0, METADATA_HW_PORT_MUX,
> +					    GFP_KERNEL);
> +		if (!md_dst)
> +			goto err_free;
> +
> +		md_dst->u.port_info.port_id = port;
> +		data->meta[port] = md_dst;
> +	}
> +
> +	ds->tagger_data = data;
> +
> +	return 0;
> +
> +err_free:
> +	while (port--)
> +		dst_release(&data->meta[port]->dst);
> +	kfree(data);
> +
> +	return -ENOMEM;
> +}
> +
> +static void mtk_oob_disconnect(struct dsa_switch *ds)
> +{
> +	struct mtk_oob_tagger_data *data = ds->tagger_data;
> +	int port;
> +
> +	for (port = 0; port < data->num_ports; port++)
> +		dst_release(&data->meta[port]->dst);
> +
> +	kfree(data);
> +	ds->tagger_data = NULL;
> +}
> +
> +static const struct dsa_device_ops mtk_oob_ops = {
> +	.name		= MTK_OOB_NAME,
> +	.proto		= DSA_TAG_PROTO_MTK_OOB,
> +	.connect	= mtk_oob_connect,
> +	.disconnect	= mtk_oob_disconnect,
> +	.xmit		= mtk_oob_xmit,
> +	.rcv		= mtk_oob_rcv,
> +};
> +
> +MODULE_DESCRIPTION("MediaTek DMA descriptor metadata DSA tag driver");
> +MODULE_LICENSE("GPL");
> +MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_MTK_OOB, MTK_OOB_NAME);
> +
> +module_dsa_tag_driver(mtk_oob_ops);
>
> --
> 2.53.0
