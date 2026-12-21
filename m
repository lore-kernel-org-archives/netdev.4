Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878386;
	b=qatubjRKy3zYQdn9SciLFHhlU+N9KjaAXSnIrJj9FVwfV2hs12Cl5CZgEU1+ffc7q513
	 n8A6FppEpYsueCcrEctXlXrG2eFZ86ghtyGFTxX4bC6LBIL13yjE2XM5zQJ44QKd6oY6n
	 oD0db3JZT9HImAN7E834OOShrFA68KJsuPktsGMMotIOfySIf3NgqgGiwGTgZ/52zGo2Y
	 lmOuqlLsRbVUgDr9YL2QFJw7tz3C3FGyUICSAKbwKx8pMQwOS2s6p/Ttxap5KwThAatrZ
	 xXEEKre0lDP8WqJtWVYuQG8qH4FBHDFh1M8FDfViEWiM0dxcSthnlYkEIytOhv/IxKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
	b=4PRbVW2pNddOnh5XpEk/DByS1hamZ58oojCzvQvvYFyY0h9JNDBG2/ezRBhbYpMU9a4X
	 0bDhamHXbE4aDLmXXn2DXmnzlk/MWwjKDUhq2KPTGqt8raODTMA0NgpVAoPPbNC1qjeVa
	 K4EJLbQVVpcj80pOjWtqE9LYIft//U+jAgXkuU5EtlNmOQAGEvgiqHXt5FG3deTf3t6ff
	 GUq7VyOqSyMbeyd/FTaMxYVhXq5KUeuyA0zm02KG/QcgtnKhlWhF6xdrS+WS1T4IGrw2I
	 PK4y/kuVXFZgs3AGkKlbPLvQQdWV7hPG6Ak88MntZHGR8+xpFblKJG4Hd510BaAoOqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=at6XAfF0;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A3D60730D7
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A3D60730D7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=at6XAfF0
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso265184a91.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878386; x=1798483186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
        b=at6XAfF017bydzgpXn1PuJ5L1jG7ix4NKo4BuDoVfqpAZ0EBXTE/Z7nCpUcQ5Gbldr
         4Xb61ENFpKzMRqKGWlVIpD6K2YoPtauJQUyxXveukJPf6zNF9omQZwsWn8afXS1ZG0Sa
         a6V1UBW28LiDLmSBwJ3OZX2kGXquOutiZssk19bWKyLzpdW25mYUEC1SHVWrip3aAuIo
         vuXAFe2Ik/3rEkh6pOiaW4gH7UTp09TwYZAE3JtN8Lk0Je//MstJs3islXXmin7RMDOb
         Xa3Ktw0vI/VhznShHvl34YwtojX87Cc2lVYHjbNtkEFHgKWEsTtVBJcJsrG05RFnlsFl
         rFgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878386; x=1798483186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
        b=No8JF+sathh6Wf7cZFsBC94bHsysNqNrSrRqxfqZh7gDzJPhQNOeIOmJ5CYnoY3ltv
         ZnMIYC9q7yElON3QP8sOKXHnzh9cmCEa5iGjVC8FUKg+Cdh0s1eoLj5UrjYfO0p9/yQz
         rEr7jW2R9ls0tKkgfn1v2/qHS/jeFFktbmzi8BkONWZq1Dw+x72Nu298n0vMJhHb/stL
         6aGV4yM7JqY259OE4IhGjogSTfO6HAF5BUNIWEOYXGlh45n0JoweB7tzcnKPes8GWbx4
         2cnNFMx3vrn3wB1TIyPb0TQxxCbdKqzT5GH3ByizrKlkIVa82y4YBS8WxtWlkF08xvYJ
         tmsQ==
X-Gm-Message-State: AB4q+uG3pZyO6TWfC/7zwmkZ0GxAWzIqjwlTB2YTU/6kHV1lqWRKpMYo
	ibTGi7eAyAjJ85AJ3FR2QxLoc5v82eedNHt4M/CJNKxs+n33zbe3Le+lLraYVQmxf4FNVBlhQvR
	z+v13MuLTrg==
X-Gm-Gg: AZFdTZe6yshM1LGEqVLqAHWY/2pFU9VcPpOg21x3IDPdRlQgFG92E0gtt0B3k+nU9dX
	4VofJQX6E7UZ1/GgoRk7DdZe6NxeEjoh/2stLatDq7YDVvO88xoQ8eRRahubouRoTGNMuv6RA1W
	0cufkAe71UML1Af2eIGktT8HRlb8RMpfGQuZ0snHuUuRceuclGmJhw4wrbyOfVCCFDp70EkNJM8
	/z3R1VrnYCV2EmmewnRAZ9CUwIelZOBZ+ZmZDIZlZoYIMsCUDncS7lV4fFVB/x4j3nTUVwVcTf6
	q1n2YggV+yNlgtQxhckMF+TFgUSk9LdgzPbbMFkTX+Vbr6QxyM73Jwel1A+c3lfCy328i3BGkTk
	WLvrrbSeHrVxDVrTlQHOq7M4bF7s2H1zl8fd1cIoHtdOEOXuoYCuNYbykIDWUA6jPOBbZV5UzCv
	mYTU7SHsaifbP6SUpZlFZRSIeSYxlRwGiaasFzbaQ+9apsmqcQhztdtZMVsMlGm7lOK81PyjVxd
	rACpeWH51oELsKA26adEdaSGyYK0uNGX/2k373b7k/2+tDzmaCAsfvz2dO3tyZ1gNnsQARyeMC4
	WKx/aoNeMn/BDOtRIaceILH843QPtDmr1xyC3T60AyFFmRt3Xvs42mCxPO62fFG9QioCFNWVmgz
	B6DamSHjwqMmyqT8EyWzP+9X5I4LPgu/Q07Eo
X-Received: by 2002:a17:90b:4b0d:b0:3bb:7b85:218c with SMTP id 98e67ed59e1d1-3bbada38c9cmr590797a91.21.1797878385724;
        Mon, 21 Dec 2026 10:39:45 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:45 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	intel-wired-lan@lists.osuosl.org,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Gerhard Engleder <gerhard@engleder-embedded.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jeroen de Borst <jeroendb@google.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Praveen Kaligineedi <pkaligineedi@google.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Meghana Malladi <m-malladi@ti.com>,
	David Carlier <devnexen@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ankit Garg <nktgrg@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Philippe Schenker <philippe.schenker@impulsing.ch>,
	Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v4 1/9] i40e: fix double free when mapping an XDP frame fails
Date: Mon, 21 Dec 2026 11:39:29 -0700
Message-ID: <20261221183927.15351-12-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221183927.15351-11-gsmecher@t0.technology>
References: <20261221183927.15351-11-gsmecher@t0.technology>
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

If DMA mapping fails, i40e_xmit_xdp_ring() leaves tx_head->xdpf set, but
the caller frees the frame. It is freed again when the ring is cleaned,
or when AF_XDP Tx reuses the slot. Clear the pointer.

Compile-tested only.

Fixes: fe63ec97e394 ("i40e: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index 7f68adb5109b0..ce56fb32bcb9e 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -3858,6 +3858,8 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 		index--;
 	}
 
+	tx_head->xdpf = NULL;
+
 	return I40E_XDP_CONSUMED;
 }
 
-- 
2.47.3

