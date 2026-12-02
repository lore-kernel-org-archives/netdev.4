Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230181;
	b=O6igEYFrRoKfFwnnhtUKWWldc30UpIvu7DTGYcqydxJzysstSLhtki8CGTGdUsK9g7be
	 NP5MW2aFwugBa8cicAj/9ECfVjyy69/cEMmwKzocUXI30xBbV5irCmQ8t5yN3bwueoDic
	 PIJSMz+13mf6kFmqRmMMhpoulYlxphTJcRbjy1CCikPEcwnJvHyJp0HZlsp50DZBKVoH1
	 na0/zw1sahfJLyWc/m/Jw0wTSMnHqsf4zQdrYolPm9U84JfsBhXo4U+f8XnaHWHZZ/f8R
	 8g/CdJVzQZ55vQx/+gZXKdE1G8jSIaJaOtQwFh6ooyAiddSCtg1TyAk2RyyIhh6zLRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/vI7mec7b1qpzMSUh4Za0C8BovOp16tjOWf0PolY5hE=;
	b=V45hAYxQqmAmPMLsVHbDF9ULB0ty15mxaL7A/Rytcsqk+WXpevCRf/mem0Rbnz0+GXfY
	 nGZfNtt/C7dcZsBbkb7tT+zywGOawOA5WbTprgkqdKrEB0xbwuIS7wVsIerwFd0ZaW9ZH
	 p8xdKIkL+bNl0Q2j4kDXk4l9bdEidvOyuAqgGHJZC6qhWxzkMnKu49irRKkOdYP6UByyr
	 l5fz94hVs2fmsZZGZX1RyoPvbsjkOo6l3ldqpyxejg9ccTG2+3jsQaW825rweA4CcPJvP
	 7QXeMDTAQHAxQCbK2gDkqvzAqtCjKLzJPi74OdavWUUYgVmRxkm7dn23tm3J0dtXBfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WoFBjhHZ;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37CD606A325
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 16:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37CD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WoFBjhHZ
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9495d543b91so806574285a.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 08:49:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230179; x=1796834979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/vI7mec7b1qpzMSUh4Za0C8BovOp16tjOWf0PolY5hE=;
        b=WoFBjhHZJ9duwiWfFbbuiwt1LMbF3OdnGoMG10rkyqL8pafclu1T89oqAqPe690WX6
         Nd2ug+R8Rl3GMsrOL4ZYzSCIeLEy5SpwmGoQtZpqoPpx/5S85HmFZnFEv41g4OG7SjjE
         ZdnygvxRsWv7/GEGNF99/n8ftAyRTh9pQHwfUzpLWvWiTdbu0/SspdXgKFbWt02AY4ou
         arvg5XScrBCzsuxsRBea36V9RkvjVPCB5UrgtZuKTvbsU+qUzB4ihmKE9eJ+puNmvly4
         HQxBzEii0DbO5JIOpRGcv7bmbURRiz/6/Hv6+s71vVqHU3ttVwxPkfI9+FnSu5lKJgH9
         g66A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230179; x=1796834979;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/vI7mec7b1qpzMSUh4Za0C8BovOp16tjOWf0PolY5hE=;
        b=FCeOKv90rBUusSNUP2ykhjw1ZkUubXBQCtjdWDkjs2TsqbRs6zGzZpoc/TCLGAAQT0
         PiiWUkj65FgNTY9wQJfCxhuHsgLXzcaSXzSwujJrG8NhXPuYemoLaqPZb5nuotrI5iFx
         7reLaXep9/T7+XcmYbo+k9rAyLORfq7DpTcNzFcV46q+rwBOiVtr+HeeBnlteIsdi8bR
         n7O5iwWK6vdvcpGlPB3jzDQPS0nqMH4hIzKKXB3L00ELCNLp6HOtx6A7m3o0zZf1oYge
         kU0Of+P6KOP2pT8YjOjUuNOp4XtzFljrRfuj+xtAWI4fW3UNOlKUCQWsTrWAgBRtyDsp
         mI2Q==
X-Forwarded-Encrypted: i=1; AL+hErGkSWdBePQMqd+GdmhUuDGMfpLjhe78LuAPbsO8fMzd89a3GOySJbeeV0jFQgsA95ktCb1zmf4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+R4pnyUn5JnWks6+GjniVU/wjLnSXQQqV1TPABMr/ISsSRxa57
	WO1v1UFNpIe/OBF4qKgO/VNYMBf8deUeVPmVIMqwwKRi0YpiDjuKvj7DihySdoq3Lnw=
X-Gm-Gg: AZFdTZdWP32lAaEMzbyKKTpHuzBNjDd6G9U6+VA9D1gYyDytJoFR083VnH8dpjCK2DG
	0RWesZc76Kav3FNlQk8WnREqWiZGx2FplwJr/EXkrQwPFPdYS8mKekmhmBnJqQ6SAzIcJxeTvOC
	5VUd/Y9+x3Gumx/vGQNcO7hT3qVuRg6Y3cH6YXIEIWsZQHI7JZ+HXRAvnU3u5sWPpBZRnvDZhR9
	M1Gj07jmKDdhH8xYCfQaOtuu158vgB9d58URbpjpF3ZdM1a3Fy2wqZtD2TBlSA6YPH7/SqmnWxc
	b+tAQx7d9mV36JCynJta70wiTfDmZnafPdAjLPTT9BTv2DgUyLy++Y0n+11uZLC6ydr2oyorWZp
	rnvI8UzieTWlRpGmTecBUVmyGVJCko+fH6f4eAwqGQ0BjCpsm0rD01cZsAzq/Fpft26a9zchhpI
	k4tmX4qT80uEvvm8iZLA9+C0/3hQh6M9DcYXyMtvmkA/xHo49dHC95Q2CwxyckUBoHZBSB7XkGN
	tLMW/MxXKaQbgn93jpMvO5YjM8PjVG8lASjdeZYbgREOssMIX+2urR9pP0G5QSkY1HXwM5f5tqs
	nTfbXhCOMKTYOdY9wy8LsMeNWH/qxOcTVaJ2k6fgvkDRjrpYlMl9Xbi2F7P5pffHu1ncclpnDUi
	I
X-Received: by 2002:a05:620a:2709:b0:93f:22be:8daa with SMTP id af79cd13be357-949ba825d76mr6420395985a.11.1796230179628;
        Wed, 02 Dec 2026 08:49:39 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34ac1esm3126877385a.15.2026.12.02.08.49.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:49:39 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Tung Nguyen <tung.quang.nguyen@est.tech>
Cc: "David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jon Maloy <jmaloy@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net
Subject: Re: [PATCH net] tipc: reject service-range connection messages sent to a datagram server
Date: Wed,  2 Dec 2026 11:49:38 -0500
Message-ID: <20261202164938.49722-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202094607.219027-1-tung.quang.nguyen@est.tech>
References: <20261202094607.219027-1-tung.quang.nguyen@est.tech>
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

On Wed, Dec 02, 2026 at 04:45:41PM +0700, Tung Nguyen wrote:
> Closes: https://lore.kernel.org/netdev/20261129001748.78733-1-bugs@stellman-greene.com/

Thanks for the fix, Tung. This link points to my patch for the
duplicate discovery request capabilities issue. The service-range
report this patch fixes is:

Closes: https://lore.kernel.org/netdev/20261129144901.90934-1-bugs@stellman-greene.com/

Andrew
