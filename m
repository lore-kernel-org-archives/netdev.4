Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878391;
	b=W+i5IRBEk0wnGJxBxb1O0qSL045tDApQ0+vWEFqCZMONiwzhRQMZpydNBPg0hubsqR4r
	 m5yOJyGe+YwTEwZ3Bm0GYLaEnoELN+y/fz1t53WwVHy4yGe7UAx562AypCSIvm0FU6GHM
	 UQo1tU5kOc4JtI42ySMCUcjFxbYtQq5T4EOKBet1xJZ5xt01SvmZPmiLX/P4Zhkmbi+Wj
	 jhisttf0DP+wJRXdR+4F2lY51toItU2hKcArou0IFr1VcN+xji15EBq2sdlCvCpi66izH
	 hycbp3bHlgvZA1D9SnGm9/A6m7bteqwBQdPZ7n4g7Y3+s+jHPkGJNTSBhQFmjHOZUuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
	b=jzkfIRdKezK8Q/RygL98B4XxFXBHEJx4/ZTeCYqjpjospMkqD2knOp0A649jVlWKOgo3
	 P3aiU0hohkED1ZpjcNoViL8DfSMWQL/2EC6kVIG4ZTObg24rFi4C5AQ8TGo581pG0h9uk
	 qEwgaM4uDOgJdASay8W+5r8f5Sw2QJ6F0CxFAuSw1x7N8vCZqSA3or6TsKGNwhXNRCkEN
	 u5enoSCsTAj8Ler9izdatkQUO4M1+qZ/ROLZa+afNvLsEdS5OQmMatUVsyaWknm4N4wLa
	 m4xbCPPU2QKhEvpIfwBVMjblkGmt5JzvWRCwx71yKhm61CgoqQD2kAVPMZhSFWLoizw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=QPPitBGy;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CB860839C1
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5CB860839C1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=QPPitBGy
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso2363420a12.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878390; x=1798483190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
        b=QPPitBGyT+vMCqUleqFKZv79ywZuJDIGV1LOTHDOXhTkXvJUdCqQFuS9cDoaNBVUmD
         yc/XQzmRwHb/dnDLTAORKz9pzq6NOxdy8d87F6Zew30DLmDsxsoYsvyY/kvopDsHHx9g
         7Vwx2rEiX/aElNDHlBCSe4aPVOqARa6cQS5PCb9SFDAmG/4cjUrdsaugmMB8y2kRcLov
         MQot5g99Hdq+vxJ3cFxmJqADDvA7cNzDh8E9bmk4ytHAHS12Mv/1rBfJl8QCFXDUFk70
         AR+OUmcyAbVk4r1cu4zv9wzV8Bv3MahoWxjVUOkVzcrlAGo8LqtRFsId17YpxqWse6nr
         jpAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878390; x=1798483190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
        b=KUOyvWZ4UPuxarZ5C+j5s60GZq7zsUkzKTACeETPYvey5fvuv94ki5YIQVBg+1/f++
         ++C/AyjryJvWgddBhD9335hJ5Hn+yazxPYsgH71DUnUiNh35HSYxxGvsWnh0WsR2LbnO
         Ar5vGlej6oc6yGRFSkpEvHZd/8qEjHoYzK5IqaduN5k3vKP3jJNoitcOITRnCEH2Vefx
         uQD0WZ1l22ABHurLO0kC/NW2/f/T3FoYlXKgOlAILXyUZtK0H81oMwGYleXiwcoBKh6E
         U6zrO9XuuAHBsv6m6He3ATzivBA4UqKozr8gJGxh/IQwpVjo/vl4fcThHpri9g+A3/Lu
         Ap0g==
X-Gm-Message-State: AB4q+uGixLU3E3u7C6+7XYuHVucHxl4cHtlix0gAXBrPq8rmJv1W0Mls
	3TocQDPUjEhGXWpkxw8VKURDpQumFqSYtRJV8B7LewgBtuIMXkJCC/fiexsFx0UeIlof/vmBN9i
	dt/+yRVY=
X-Gm-Gg: AZFdTZfEuQfbBkOqzS/Y5L9g0N0Gx0o1GZ0cStqIETwX7cbt0Cs7qUp254M++kcZ8UA
	t1g/nJK5OBYFA7CAaT8134nN2LnejDqwbFYQWJVZzWqHC4rpFzyVzbZERYwmfSOCCPaiFJqksZc
	mTPh7JSArKqwPZQNCQWnJrPdRptLhMZoQmmtwxcidnEl/oMGHaKPnaa9iVRn/Ko27NcaLqDji4H
	vF4wWstDhXI5y9SiMWrZ8kudQJ2O0ERpHFgcJBcbuBOf/pRPKV5rGMVNVctXH4TOXup4XIO3Z6/
	CvSF6RhTLAx7p7euoBeAtW8NLzPbE3/BWdK0Z5zMpmmJWykOEikEO3meKOe30DLqIfsqkA6rRim
	zTIyCWuKoqYqBfSPGHgCJCkLfm7W4sxKMfuv07p9Y5w51m9TRLoH/CIxaUuQnnKOVv+5nzp4oBV
	5sQpYdxGOeZUAncU7uUqg1osm5KL5r+psRQReWDfYIH9xXXFtfCmdk1BpflVnHhwcuTOql3+UMd
	bmyYxLzXLErqIQJnKMZSq1BM5joklsRag9ZF7m+t5pOOBtYLgPYXCbR4JIM5CXsYiK2Jn328Evr
	HDr9AIcUtofUyhbOl5iWnfWJ8sUvZKECdG3XpOLtOk50CfHWwugXYC2hMRAKaLl7BvNkuHGVzXg
	65qVbgDRM6joT9dNdcVACscsgNImW4E6X1bM=
X-Received: by 2002:a17:90b:180a:b0:3b9:c18e:7616 with SMTP id 98e67ed59e1d1-3b9c18e765amr5429403a91.35.1797878390180;
        Mon, 21 Dec 2026 10:39:50 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:49 -0800 (PST)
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
Subject: [PATCH net v4 4/9] ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
Date: Mon, 21 Dec 2026 11:39:32 -0700
Message-ID: <20261221183927.15351-15-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If ixgbe_xmit_xdp_ring() then fails, the copy
is leaked. Free it.

Tested on 82599 (X520) by overrunning the Tx ring through a loopback
plug: each failed XDP_TX leaked a page before, and none do now.

Fixes: d0bcacd0a130 ("ixgbe: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 0d56466956c1f..37ca74862331d 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -131,8 +131,10 @@ static int ixgbe_run_xdp_zc(struct ixgbe_adapter *adapter,
 		result = ixgbe_xmit_xdp_ring(ring, xdpf);
 		if (static_branch_unlikely(&ixgbe_xdp_locking_key))
 			spin_unlock(&ring->tx_lock);
-		if (result == IXGBE_XDP_CONSUMED)
+		if (result == IXGBE_XDP_CONSUMED) {
+			xdp_return_frame(xdpf);
 			goto out_failure;
+		}
 		break;
 	case XDP_DROP:
 		result = IXGBE_XDP_CONSUMED;
-- 
2.47.3

