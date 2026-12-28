Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450892;
	b=gd9RZpAPZ+qw10qIPDrlzVcsuXw/VueIIJjAlNXNJRJ4nmJhdhgADLZjBx9eNZE0nwSH
	 Tfc7TKRTqFWJgqyzF/bxDg7VWhfVwNe/Vged0lOzgOvHIVDtDOCUVfuEP0RDi7rPmaQew
	 /PMTcI2OYYuC94nb3XP5NjvmwrUYmufHp8EKIQyJtQdDjT4FWSQhd5zJu7dz4wrXRNtRs
	 6QXLBdDBDbREvYhgE3ObpFoZkBRg3X1gxlhfpXzvaBwVtlQDZJASuJVhA2FGcQWm1jiNv
	 EITf/SY8ITnb8I/CbnSB7uv9Rt2qFGOsajzIntgiSQ/lzX/tfrg5cCw4QQvD9rMG0uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cSeCFI5nLkxZhTTlWVX8MlznhpYfdpfqm5l6bAvmH3g=;
	b=PAuPIjSEkhBb03rEuGk1Pfp507Z5aPY4ePkU1xCsyNY2fxGCz9Tf/Xn/ISBygNBpkOmY
	 GXSjNsAEfjfS0lWqEU6uxA1K2PybieiVLKdia8GHbcPQotZggradKIm9Ic3k5SB0Rkqnk
	 oN6ugfRW34u+EgQYDmyBmtNkKc5FZrvg9D9xrIfJxoU29w/CHNOZP32dvTkhlD4R8COPX
	 OiBc+asrmvNxoKe0ccSMJaNRnLSuOwV9VdziiQfcqfpCdAccO4nZmSVJ1+ErX1qI4M8EF
	 HsXtxDDMRd8sw10H39KGdZA5MXIKoFyeJGgotiUGadH3FmJSqM4RZiVDfIvr87N7svQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyiHklWz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291B5606A684
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291B5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyiHklWz
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-513bdb69fa2so3577089fac.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 01:41:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798450891; cv=none;
        d=google.com; s=arc-20260327;
        b=cmoFjc+dS4+YrL8aJ3ZbTPCmasr/Jrn1Y8LK8fyIeBlAmLyxhnOXnJP9KG30jEVKPS
         VyR16xcenBQthuk6fvyXilfF2MHWhOxbWg55uSUBaINxoqAq7Lt35bQ8qODsmwCLbA2p
         49pGcny+aafCIhYSaaBYq/5o1rVTiUjYIdKRsutsGsYraQwt5yCcfzS6eebeCdTlgbV7
         WTb6WkdEsXjISudBunj+TfQpTzV6GZioD+vF6mOVpCvQh+HCb3FjHe+LSh2jogLEZjX1
         HjqtDYHMtK97EZwCQ1XjTckef+Z+FooPpWWn/Yb8ubwZEKwMXwyfwNvAf6/N3hxa+nIU
         JoEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cSeCFI5nLkxZhTTlWVX8MlznhpYfdpfqm5l6bAvmH3g=;
        fh=aQjK6XyTSzvGS3NxoVT86Dtlnoztm/lCR+LnPsPGYYs=;
        b=q0B1OCU5BznQRd9TTEtWirSBcKmtcx0eCLTIqEGlexPag4N+7AfDe8X80qclsmQSGY
         HH8Zq6VOZjJLABeg6e6hi/Sm29Px7RFWL+/ylX1+wjUja+5y7kZMYZ2G5trWHtM/iV7J
         pNdkhDy26MknExwBeJ3fNRlN21gtLMmI1jGoDmE1RxdcpUjs/wl+GB8xNsn2xDvVp5XG
         K/pgl7dzpW7SG3VekpIQd2VeMFwl3/WqLNt9TB6IfvwltMOIiipXlRkX+jViC8UCUCnb
         /EVyZosOwaqgRDOsWgP9ug/gZQJunPySI5gVNTYm7aygzVxuJGdJxU3XTNLVd36vWwBW
         Dt4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450891; x=1799055691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cSeCFI5nLkxZhTTlWVX8MlznhpYfdpfqm5l6bAvmH3g=;
        b=UyiHklWzLBV1Db+Jri2TNtxkLKnhEgdzvc4f4v3ohE1E53pEdW4DYIQGJwcpuIlMDK
         HcFij5uo3sIy9/fJAFjYg8PgNHqFp6GU2SNe2J+rUScKWLMOaUwu0KBH8OWji+EUqQLP
         mUXglzgKhezYewMemzSn17cMSrprPftQos9IB3vgvuiBc9OCbAJwZXwupiBelVGxeaVB
         rxlcVcj14PWKRoGw7VpIhQwLk/KAerMvsoLIqLuaGGW/Zqp4I2UYfboIvoTmv9I8u3Ww
         EPuNc5eNJ6cgf3AXNrDTz9zsFsi+pIY1gzjyQIkA07+3oCQaZL0ZQt3YeV/Dr/9Z3vFF
         YQUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450891; x=1799055691;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSeCFI5nLkxZhTTlWVX8MlznhpYfdpfqm5l6bAvmH3g=;
        b=1gnXo/4KlbvOh3hrGyosm/cZAMsTj7/qAcca1zTww67mT/KcDv/5dTRYT6BupDRcEa
         8Is3FVmvDVUTV2MJIWn+r29ZTIJ+ACujYinAyM9UaD0C8tfk0kRHAxW33661D9hPBjAy
         n82sowlm2b8ix+LUyduGmpmYGFcR44Vb6c3LHeuHaN8hQca+Bf7Y9y9z05vvV1sPtIfO
         tuFwf1VUVAVKoODxdI7MY+Q/R3z/465c2uy83BGXpF4ZLVo+dQPFGov9OmEWJZhPsr1n
         YmHLeHPRejuNd6dv0iHPzq6GyZniNLDZFwDbOBuckAahmMaPeTUV4WPXBrBskSan52ju
         vyzw==
X-Gm-Message-State: AB4q+uGD59K7jy6DbBG9lAw1Om+Jt/WTTaCRIMdp0MdG3H7YNaQfeh2k
	yu0oTaOiVanqUt/CyJ+NCefa5PusLvdtUA4MR4V16+DLVYEDea+2PKWtbfIxIxVTe3TakPMh4Os
	oTdKd5YBJU8Udsongh456Q4Jx5tvXWu4=
X-Gm-Gg: AZFdTZc9Iq1rkGfETHLyrW0OHwPTNAa8DSYJpeSdjlxaj1jFw41jloNGZO0BwmNBpbM
	U+do6y+8EPRA5xESlNhfdG/iSzJTYgagTxJizpO8jbHYadunPnmxKGt4YLJugGCTRozV9WeZiQ2
	5ENl9XIRDU0/vh6MsJ/Jfjbme2eXRDbq+BkMTawmkvzdtZDen5IVgI+7GYzfzElex2xyQ9piCjZ
	4QJAF4hLRbjzXCMnX0pooW7hV20v+AyK5gfhhhD3ELXjbXutui8GTcLw8yWoj1cby8Xc3wWk6g4
	mLC5wel1aeIAIudcrRaCRjiO3AR2JtHjQ0AkGD/iK3cF8sgLkQWthvXTi+YRMGp1DbqzbJPSZld
	wZV0oM3tZPbdllzrrRyPCx/vGdL2J6c0e0EaOQJAOW6rRVUV9Jq6A8Yanwg==
X-Received: by 2002:a05:6870:7242:10b0:524:d66d:9d88 with SMTP id
 586e51a60fabf-524d66d9fb0mr5712100fac.62.1798450890973; Mon, 28 Dec 2026
 01:41:30 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223065811.94575-3-michele.dionisio@gmail.com> <179835678344.179043.15979057747560273080@kernel.org>
In-Reply-To: <179835678344.179043.15979057747560273080@kernel.org>
From: Michele Dionisio <michele.dionisio@gmail.com>
Date: Mon, 28 Dec 2026 10:41:26 +0100
X-Gm-Features: Aa3M54opEEqqYX0d4Eo3n1UDJx2CHkmDQ_gX17dMLHlpaSk8d_gnyJfjtvPcjRM
Message-ID: <CAFwEtmoMzTqXrnyRuz3W-uBMbrDYua9pnptnXXqihckVg7xm3w@mail.gmail.com>
Subject: Re: [PATCH net 2/2] selftests: net: test which ARP replies confirm reachability
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Could wait_state() be built on top of ksft_busy_wait(), passing
> deadline=3DTIMEOUT?

Yes, v2 will use it.

Michele

Il giorno dom 27 dic 2026 alle ore 08:33
<netdev-bot+sashiko@kernel.org> ha scritto:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] selftests: net: hand-rolled polling loop in Link.wait_state()
>
> --
>
> > diff --git a/tools/testing/selftests/net/arp_bcast_reply.py b/tools/tes=
ting/selftests/net/arp_bcast_reply.py
> > --- /dev/null
> > +++ b/tools/testing/selftests/net/arp_bcast_reply.py
> > @@ -0,0 +1,146 @@
> > +#!/usr/bin/env python3
> > +# SPDX-License-Identifier: GPL-2.0
> > +
> > +"""
> > +Test which ARP replies confirm the reachability of a neighbour.
> > +
> > +The host under test is a namespace with one end of a veth pair.  The o=
ther
> > +end has no IP address: the test itself answers the ARP requests from t=
here
> > +with a packet socket, so that it controls the destination of the reply=
 (link
> > +layer unicast or broadcast) and its target hardware address.
> > +"""
> > +
> > +import socket
> > +import struct
> > +import time
> > +
> > +from lib.py import KsftNamedVariant, NetNS, NetNSEnter
> > +from lib.py import ip, ksft_eq, ksft_exit, ksft_not_in, ksft_run, \
> > +    ksft_variants
> > +
> > +HOST_IF =3D "veth-host"
> > +PEER_IF =3D "veth-peer"
> > +HOST_IP =3D "192.0.2.1"
> > +PEER_IP =3D "192.0.2.2"
> > +HOST_MAC =3D "02:00:00:00:00:01"
> > +PEER_MAC =3D "02:00:00:00:00:02"
> > +OTHER_MAC =3D "02:00:00:00:00:03"
> > +BCAST_MAC =3D "ff:ff:ff:ff:ff:ff"
> > +
> > +ETH_P_ARP =3D 0x0806
> > +ARPOP_REQUEST =3D 1
> > +ARPOP_REPLY =3D 2
> > +ARP_FMT =3D "!HHBBH6s4s6s4s"
> > +TIMEOUT =3D 5
> > +
> > +
> > +def mac(addr):
> > +    """Convert a MAC address to bytes."""
> > +    return bytes.fromhex(addr.replace(":", ""))
> > +
> > +
> > +class Link:
> > +    """The host under test, and the packet socket on the other end."""
> > +
> > +    def __init__(self):
> > +        self.host =3D NetNS()
> > +        self.peer =3D NetNS()
> > +
> > +        ip(f"link add {HOST_IF} address {HOST_MAC} netns {self.host} "
> > +           f"type veth peer name {PEER_IF} address {PEER_MAC} "
> > +           f"netns {self.peer}")
> > +        ip(f"addr add {HOST_IP}/24 dev {HOST_IF}", ns=3Dself.host)
> > +        ip(f"link set {HOST_IF} up", ns=3Dself.host)
> > +        ip(f"link set {PEER_IF} up", ns=3Dself.peer)
> > +
> > +        with NetNSEnter(self.peer):
> > +            self.sock =3D socket.socket(socket.AF_PACKET, socket.SOCK_=
RAW,
> > +                                      socket.htons(ETH_P_ARP))
> > +        self.sock.bind((PEER_IF, ETH_P_ARP))
> > +
> > +    def __enter__(self):
> > +        return self
> > +
> > +    def __exit__(self, ex_type, ex_value, ex_tb):
> > +        self.sock.close()
> > +        del self.peer
> > +        del self.host
> > +
> > +    def wait_request(self):
> > +        """Wait for a request for PEER_IP, return its destination MAC.=
"""
> > +        end =3D time.monotonic() + TIMEOUT
> > +        while (left :=3D end - time.monotonic()) > 0:
> > +            self.sock.settimeout(left)
> > +            frame =3D self.sock.recv(2048)
> > +            arp =3D struct.unpack_from(ARP_FMT, frame, 14)
> > +            if arp[4] =3D=3D ARPOP_REQUEST and arp[8] =3D=3D socket.in=
et_aton(PEER_IP):
> > +                return frame[:6]
> > +        raise TimeoutError("no ARP request received")
> > +
> > +    def send_reply(self, dst, tha):
> > +        """Send the reply for PEER_IP to dst, with target MAC tha."""
> > +        eth =3D mac(dst) + mac(PEER_MAC) + struct.pack("!H", ETH_P_ARP=
)
> > +        arp =3D struct.pack(ARP_FMT, 1, 0x0800, 6, 4, ARPOP_REPLY,
> > +                          mac(PEER_MAC), socket.inet_aton(PEER_IP),
> > +                          mac(tha), socket.inet_aton(HOST_IP))
> > +        self.sock.send(eth + arp)
> > +
> > +    def resolve(self, dst, tha):
> > +        """Make the host resolve PEER_IP and answer its request."""
> > +        with NetNSEnter(self.host):
> > +            with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as u=
dp:
> > +                udp.sendto(b"x", (PEER_IP, 9))
> > +        ksft_eq(self.wait_request(), mac(BCAST_MAC),
> > +                "the first request is broadcast")
> > +        self.send_reply(dst, tha)
> > +
> > +    def wait_state(self, done):
> > +        """Wait until done(state) is true, return the last state seen.=
"""
> > +        end =3D time.monotonic() + TIMEOUT
> > +        while True:
> > +            neigh =3D ip(f"neigh show {PEER_IP} dev {HOST_IF}", json=
=3DTrue,
> > +                       ns=3Dself.host)
> > +            state =3D neigh[0]["state"][0] if neigh else "NONE"
> > +            if done(state) or time.monotonic() > end:
> > +                return state
> > +            time.sleep(0.01)
> > +
> > +
> > +@ksft_variants([
> > +    KsftNamedVariant("unicast", HOST_MAC),
> > +    KsftNamedVariant("broadcast", BCAST_MAC),
> > +])
> > +def resolve_confirms(dst):
> > +    """A reply to our own request makes a new entry REACHABLE."""
> > +    with Link() as link:
> > +        link.resolve(dst, HOST_MAC)
> > +        state =3D link.wait_state(lambda s: s not in ("NONE", "INCOMPL=
ETE"))
> > +        ksft_eq(state, "REACHABLE")
> > +
> > +
> > +@ksft_variants([
> > +    KsftNamedVariant("unicast", HOST_MAC),
> > +    KsftNamedVariant("broadcast", BCAST_MAC),
> > +])
> > +def probe_confirms(dst):
> > +    """A reply to our own unicast probe makes the entry REACHABLE agai=
n."""
> > +    with Link() as link:
> > +        ip(f"neigh add {PEER_IP} lladdr {PEER_MAC} dev {HOST_IF} nud p=
robe",
> > +           ns=3Dlink.host)
> > +        ksft_eq(link.wait_request(), mac(PEER_MAC), "the probe is unic=
ast")
> > +        link.send_reply(dst, HOST_MAC)
> > +        state =3D link.wait_state(lambda s: s !=3D "PROBE")
> > +        ksft_eq(state, "REACHABLE")
> > +
> > +
> > +def other_host_does_not_confirm():
> > +    """A broadcast reply to the request of another host does not confi=
rm."""
> > +    with Link() as link:
> > +        link.resolve(BCAST_MAC, OTHER_MAC)
> > +        state =3D link.wait_state(lambda s: s not in ("NONE", "INCOMPL=
ETE"))
> > +        ksft_not_in(state, ("NONE", "INCOMPLETE", "FAILED", "REACHABLE=
"))
> > +
> > +
> > +if __name__ =3D=3D "__main__":
> > +    ksft_run([resolve_confirms, probe_confirms, other_host_does_not_co=
nfirm])
> > +    ksft_exit()
> >
>
> [Severity: Low]
> This isn't a bug, but Link.wait_state() open-codes a polling loop with a
> time.monotonic() deadline and time.sleep(0.01), which is what
> ksft_busy_wait() in tools/testing/selftests/net/lib/py/ksft.py already
> provides. Other Python tests in this directory, such as
> fdb_notify_portid.py and nl_netdev.py, use the shared helper.
>
> Keeping a private copy means one more loop to maintain, and a timeout
> here is not reported as such: wait_state() silently returns the last
> state seen and the failure only shows up in the ksft_eq() or
> ksft_not_in() check of the caller. ksft_busy_wait() would report that
> the condition timed out.
>
> Could wait_state() be built on top of ksft_busy_wait(), passing
> deadline=3DTIMEOUT? The helper does not return a value, so the condition
> would have to record the last state for the callers to check. If there
> is a reason the helper does not fit here, could you explain it?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261223065811.94575-1-michele.dionisio%40gmail.com
