Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=208.125.0.237
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798917228;
	b=gDjP3KNYvaWUwHR1wTKNtBhEXj/CV70Og2MIQl8kbac7ubdr6AqQ2ZtPyjhkZ5QZPgIZ
	 DI0Aq6LjPkp2ZCDe1TthfrIwyg+HMXk7mr+OEyXY4v0E26sfsHvSu7eFIqW9TWlHJFV+B
	 YlzdEfzei2OX3K9KCvwnmHWam4l2TqEkoXygg9531dIu6nRgUrMLJiOsJKS9kjpzC1wcI
	 D2uaqsmEHARasT0YGyXsdtDsuFlAwiULR8ouVAm1Ytmio3rABn2oKBMWYHmtfLN+qPzeJ
	 5SFMeNqLk14V9uJSBuybfz4ffKEriShDm1dtyXVEYDgqURCwTPCH6sbBkX2cq0nYkTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798917228;
	h=DMARC-Filter:DKIM-Signature:X-MDAV-Result:X-MDAV-Processed:Received:
	 X-Spam-Processed:X-MDRemoteIP:X-MDHelo:X-MDArrival-Date:
	 X-Authenticated-Sender:X-Return-Path:X-Envelope-From:
	 X-MDaemon-Deliver-To:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer:X-MDCFSigsAdded;
	bh=oKwFBXs2sYsYsyot9Rg7/UiOgZ2imsewdYQhaDa9rG8=;
	b=ahpd+AFAwXDnvhOcbcnWJvl914EH1VwB3Ae/ysJWiGr+Vryc3Ltw06xWTPfgBWM6l5LH
	 xTPDKzQ7d5let81l/sp0yzMMIRqOHKrZb/oONtatn+WKyKwjuN4pSmVNZiquNx9I/m/bK
	 OoZu/lI1GPuM7aBaD9Kd6wYgx096jW4fOl7DXlyg41HA0COxuXoSZXlsl4cCOc9PI1gbK
	 41dGzSe9nm3kRrsU6NsVbI3yFS+UQYWDcNEnY1bA1HYE4Pm8Kff/fQ6bgMaxt5v0Z/3aY
	 4NjNOaQEj3z1sqJjvxV/bVEj1qVBjNzm7+bXnfGgP1XRuVBv6H/d6OjQ2GvMZYAiukA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=auristor.com;
	spf=pass smtp.mailfrom=auristor.com;
	dkim=pass header.d=auristor.com header.i=jaltman@auristor.com header.a=rsa-sha256 header.s=MDaemon header.b=iPuCO71o;
	arc=none smtp.remote-ip=208.125.0.237
Received: from monticello.secure-endpoints.com (monticello.secure-endpoints.com [208.125.0.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20392606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 19:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20392606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=auristor.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=auristor.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=auristor.com header.i=jaltman@auristor.com header.a=rsa-sha256 header.s=MDaemon header.b=iPuCO71o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=auristor.com; s=MDaemon; r=y; l=12131; t=1798917183;
	x=1799521983; i=jaltman@auristor.com; q=dns/txt; h=Content-Type:
	Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	Content-Transfer-Encoding:Message-Id:References:To; z=Received:=
	20from=20smtpclient.apple=20([66.108.136.248])=20by=20auristor.c
	om=20(208.125.0.237)=20(MDaemon=20PRO=20v26.5.2)=20=0D=0A=09with
	=20ESMTPSA=20id=20md5001006096493.msg=3B=20Sat,=2002=20Jan=20202
	7=2014=3A13=3A02=20-0500|Content-Type:=20multipart/signed=3B=0D=
	0A=09boundary=3D"Apple-Mail=3D_6AD03BAC-9EF9-4AC1-A08B-6B3C5DCEF
	E6C"=3B=0D=0A=09protocol=3D"application/pkcs7-signature"=3B=0D=0
	A=09micalg=3Dsha-256|Mime-Version:=201.0=20(Mac=20OS=20X=20Mail=
	2016.0=20\(3901.300.60.1.1\))|Subject:=20Re=3A=20[PATCH=20net=20
	5/7]=20rxrpc=3A=20Fix=20ack=20parsing=20to=20mark=20reneged=20AC
	Ks=20as=0D=0A=20lost=20for=20RACK-TLP|From:=20Jeffrey=20Altman=2
	0<jaltman@auristor.com>|In-Reply-To:=20<20270101004623.2197878-6
	-dhowells@redhat.com>|Date:=20Sat,=202=20Jan=202027=2014=3A13=3A
	27=20-0500|Cc:=20netdev@vger.kernel.org,=0D=0A=20Marc=20Dionne=2
	0<marc.dionne@auristor.com>,=0D=0A=20Jakub=20Kicinski=20<kuba@ke
	rnel.org>,=0D=0A=20"David=20S.=20Miller"=20<davem@davemloft.net>
	,=0D=0A=20Eric=20Dumazet=20<edumazet@google.com>,=0D=0A=20Paolo=
	20Abeni=20<pabeni@redhat.com>,=0D=0A=20Simon=20Horman=20<horms@k
	ernel.org>,=0D=0A=20linux-afs@lists.infradead.org,=0D=0A=20linux
	-kernel@vger.kernel.org,=0D=0A=20stable@vger.kernel.org|Content-
	Transfer-Encoding:=20quoted-printable|Message-Id:=20<2CB1292C-E9
	02-4685-AC7B-91295FE07FF4@auristor.com>|References:=20<202701010
	04623.2197878-1-dhowells@redhat.com>=0D=0A=20<20270101004623.219
	7878-6-dhowells@redhat.com>|To:=20David=20Howells=20<dhowells@re
	dhat.com>; bh=oKwFBXs2sYsYsyot9Rg7/UiOgZ2imsewdYQhaDa9rG8=; b=iP
	uCO71oZv6EvXBVDJrknblKDgPhiudkpKMD/fkkhztrmi2cfk4FGzEf6Uo1iK/MgZ
	b9QBTOYweEctTWSirDbds0HmU6rZUi+DvR5rwvuhJUmCo1dO6Hu7YVrYCxeViQAl
	OT/75H7EDw3i0AaVI62LGDGIQszo71wHmwaGg6Rug=
X-MDAV-Result: clean
X-MDAV-Processed: monticello.secure-endpoints.com, Sat, 02 Jan 2027 14:13:03 -0500
Received: from smtpclient.apple ([66.108.136.248]) by auristor.com (208.125.0.237) (MDaemon PRO v26.5.2) 
	with ESMTPSA id md5001006096493.msg; Sat, 02 Jan 2027 14:13:02 -0500
X-Spam-Processed: monticello.secure-endpoints.com, Sat, 02 Jan 2027 14:13:02 -0500
	(not processed: message from trusted or authenticated source)
X-MDRemoteIP: 66.108.136.248
X-MDHelo: smtpclient.apple
X-MDArrival-Date: Sat, 02 Jan 2027 14:13:02 -0500
X-Authenticated-Sender: jaltman@auristor.com
X-Return-Path: prvs=1827c3e134=jaltman@auristor.com
X-Envelope-From: jaltman@auristor.com
X-MDaemon-Deliver-To: netdev@vger.kernel.org
Content-Type: multipart/signed;
	boundary="Apple-Mail=_6AD03BAC-9EF9-4AC1-A08B-6B3C5DCEFE6C";
	protocol="application/pkcs7-signature";
	micalg=sha-256
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH net 5/7] rxrpc: Fix ack parsing to mark reneged ACKs as
 lost for RACK-TLP
From: Jeffrey Altman <jaltman@auristor.com>
In-Reply-To: <20270101004623.2197878-6-dhowells@redhat.com>
Date: Sat, 2 Jan 2027 14:13:27 -0500
Cc: netdev@vger.kernel.org,
 Marc Dionne <marc.dionne@auristor.com>,
 Jakub Kicinski <kuba@kernel.org>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>,
 Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>,
 linux-afs@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <2CB1292C-E902-4685-AC7B-91295FE07FF4@auristor.com>
References: <20270101004623.2197878-1-dhowells@redhat.com>
 <20270101004623.2197878-6-dhowells@redhat.com>
To: David Howells <dhowells@redhat.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-MDCFSigsAdded: auristor.com


--Apple-Mail=_6AD03BAC-9EF9-4AC1-A08B-6B3C5DCEFE6C
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8


> On Dec 31, 2026, at 7:46=E2=80=AFPM, David Howells =
<dhowells@redhat.com> wrote:
>=20
> If a packet that was ACK'd becomes NAK'd (ie. the peer discarded it), =
the
> now-missing packet shouldn't immediately contribute to RACK-TLP's =
packet
> reordering detection and loss detection by timestamp.  The packet =
wasn't
> lost due to network issues such as reordering - it was received by the =
peer
> (and we were informed of such) and then the peer discarded it, =
requiring a
> resend.
>=20
> Fix this by marking reneged ACKs as lost immediately.
>=20
> Fixes: 7c482665931b ("rxrpc: Implement RACK/TLP to deal with =
transmission stalls [RFC8985]")
> Link: =
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261020201258.290827-=
1-dhowells%40redhat.com
> Signed-off-by: David Howells <dhowells@redhat.com>
> cc: Marc Dionne <marc.dionne@auristor.com>
> cc: Jeffrey Altman <jaltman@auristor.com>
> cc: Eric Dumazet <edumazet@google.com>
> cc: "David S. Miller" <davem@davemloft.net>
> cc: Jakub Kicinski <kuba@kernel.org>
> cc: Paolo Abeni <pabeni@redhat.com>
> cc: Simon Horman <horms@kernel.org>
> cc: linux-afs@lists.infradead.org
> cc: stable@vger.kernel.org
> ---
> net/rxrpc/ar-internal.h |  4 ++++
> net/rxrpc/input.c       |  4 +++-
> net/rxrpc/input_rack.c  | 17 +++++++++++++++++
> 3 files changed, 24 insertions(+), 1 deletion(-)
>=20
> diff --git a/net/rxrpc/ar-internal.h b/net/rxrpc/ar-internal.h
> index f0c8cbcc5dd5..20dd6bb86b63 100644
> --- a/net/rxrpc/ar-internal.h
> +++ b/net/rxrpc/ar-internal.h
> @@ -1257,6 +1257,10 @@ void rxrpc_input_rack(struct rxrpc_call *call,
>      struct rxrpc_ack_summary *summary,
>      struct rxrpc_txqueue *tq,
>      unsigned long new_acks);
> +void rxrpc_input_reneged_acks(struct rxrpc_call *call,
> +      struct rxrpc_ack_summary *summary,
> +      struct rxrpc_txqueue *tq,
> +      unsigned long reneged_acks);
> void rxrpc_rack_detect_loss_and_arm_timer(struct rxrpc_call *call,
>  struct rxrpc_ack_summary *summary);
> ktime_t rxrpc_tlp_calc_pto(struct rxrpc_call *call, ktime_t now);
> diff --git a/net/rxrpc/input.c b/net/rxrpc/input.c
> index cb34b428336e..cd931c0a6678 100644
> --- a/net/rxrpc/input.c
> +++ b/net/rxrpc/input.c
> @@ -888,7 +888,7 @@ static void rxrpc_input_soft_ack_tq(struct =
rxrpc_call *call,
>    rxrpc_seq_t *lowest_nak)
> {
> unsigned long prev_sack_mask =3D 0, flipped, new_acks =3D 0;
> - unsigned long a_to_n, n_to_a =3D 0;
> + unsigned long a_to_n =3D 0, n_to_a =3D 0;
> int new, a, n, prev_sack_nr;
>=20
> /* The SACK table could be shorter than the previous. */
> @@ -957,6 +957,8 @@ static void rxrpc_input_soft_ack_tq(struct =
rxrpc_call *call,
> if (summary->acked_serial)
> rxrpc_input_soft_rtt(call, summary, tq);
>=20
> + if (unlikely(a_to_n))
> + rxrpc_input_reneged_acks(call, summary, tq, a_to_n);
> new_acks |=3D n_to_a;
> if (new_acks)
> rxrpc_input_rack(call, summary, tq, new_acks);
> diff --git a/net/rxrpc/input_rack.c b/net/rxrpc/input_rack.c
> index bd29c53af04a..22c063e294da 100644
> --- a/net/rxrpc/input_rack.c
> +++ b/net/rxrpc/input_rack.c
> @@ -142,6 +142,23 @@ void rxrpc_input_rack(struct rxrpc_call *call,
> trace_rxrpc_rack_update(call, summary);
> }
>=20
> +/*
> + * Mark packets that flipped from Acked to Nacked in the SACK table =
as being
> + * lost.
> + */
> +void rxrpc_input_reneged_acks(struct rxrpc_call *call,
> +      struct rxrpc_ack_summary *summary,
> +      struct rxrpc_txqueue *tq,
> +      unsigned long reneged_acks)
> +{
> + while (reneged_acks) {
> + unsigned int ix =3D __ffs(reneged_acks);
> +
> + __clear_bit(ix, &reneged_acks);
> + rxrpc_rack_mark_lost(call, tq, ix);
> + }
> +}
> +
> /*
>  * Update the reordering window [RFC8985 6.2 Step 4].  Returns the =
updated
>  * duration of the reordering window.
>=20

This patch requires that rxrpc_is_ack_valid() provide a more definitive =
answer to whether the ACK has been reordered or not.  Given the history =
of the previousPacket field as documented at=20

  https://registrar.central.org/rx-spec.txt

the previousPacket field cannot be a reliable indicator.  =
rxrpc_is_ack_valid() has logic to filter out previousPacket values =
outside the current window (for OpenAFS versions that wrote DATA packet =
serial numbers there instead of sequence numbers) but there is other =
previousPacket misuse in the wild.

AuriStor Rx switched to tracking ACK packet serial numbers and using =
them as the secondary check after ackPacket.firstPacket field.  The =
rxrpc equivalent would look something like=20

struct rxrpc_call {
    ...
    rxrpc_serial_t          acks_last_serial;=20
    =E2=80=A6
}

static bool rxrpc_is_ack_valid(struct rxrpc_call *call,
rxrpc_seq_t hard_ack, rxrpc_serial_t serial)
{
    rxrpc_seq_t base =3D READ_ONCE(call->acks_hard_ack);

    if (after(hard_ack, base)) {
        /*
         * The window advanced. The last-ACK serial is only a
         * secondary comparison for when hard_ack =3D=3D base, so it is
         * safe to reset it here.
         */
        call->acks_last_serial =3D serial;
        return true;
    }

    if (before(hard_ack, base))
        return false; /* firstPacket regressed */

    /*
     * Serial 0 means we've not yet seen an ACK for this call; serials =
are
     * per-connection so the first could be anywhere in the number =
space.
     */
    if (call->acks_last_serial && !after(serial, =
call->acks_last_serial))
        return false; /* Duplicate or reordered ACK */

    call->acks_last_serial =3D serial;
    return true;
}

The ACK serial number is used as a secondary comparison because IBM =
AFS/OpenAFS=20
Rx treats a DATA packet with a zero serial number as if it were never =
transmitted
and doesn=E2=80=99t prevent the assignment of zero as a serial number =
when wrapping.

AuriStor Rx never sends a zero serial number.

The worst case with the above algorithm is that an ACK packet is dropped =
once
each 2^32 packets sent on a given connection.

With a stricter enforcement of ACK packet ordering the proposed patch is =
in my opinion correct.

Reviewed-by: Jeffrey Altman <jaltman@auristor.com =
<mailto:jaltman@auristor.com>>


--Apple-Mail=_6AD03BAC-9EF9-4AC1-A08B-6B3C5DCEFE6C
Content-Disposition: attachment;
	filename=smime.p7s
Content-Type: application/pkcs7-signature;
	name=smime.p7s
Content-Transfer-Encoding: base64

MIAGCSqGSIb3DQEHAqCAMIACAQExDzANBglghkgBZQMEAgEFADCABgkqhkiG9w0BBwEAAKCCDRsw
ggY0MIIEHKADAgECAhBAAZimBAJ19t4m6OTgn3OxMA0GCSqGSIb3DQEBCwUAMDoxCzAJBgNVBAYT
AlVTMRIwEAYDVQQKEwlJZGVuVHJ1c3QxFzAVBgNVBAMTDlRydXN0SUQgQ0EgQTE0MB4XDTI1MDgx
NDAwMzg1N1oXDTI3MTEwMTAwMzc1N1owgcwxKDAmBgNVBAUTH0EwMTQxMEMwMDAwMDE5OEE2MDQw
MjY3MDAxMEYyNjIxGTAXBgNVBGETEE5UUlVTK05ZLTM1ODIyMzcxFTATBgNVBAoTDEF1cmlTdG9y
IEluYzEZMBcGA1UEAxMQSmVmZnJleSBFIEFsdG1hbjEPMA0GA1UEBBMGQWx0bWFuMRAwDgYDVQQq
EwdKZWZmcmV5MSMwIQYJKoZIhvcNAQkBFhRqYWx0bWFuQGF1cmlzdG9yLmNvbTELMAkGA1UEBhMC
VVMwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQDKtXD1tqgXxlJvgI10FM0ZvyWukq2I
eXgVhbgOk4k4PbRk1TvrGB04QatXac9soW7yHv6RhoovQ+URaXBEpBYxOE8Tsx+XfKZNkGbWj9bE
dWgi8HPb33rf8eKFuhjx1QEv/YtD7lGIp7RhKWC5kBfvyut8o3XJmJF0hCR1m663wsttrn89dwZc
zLU4JUjbTF0ukM0DbDk55ItDB4dXnW/uRfhrVuemMvbDily+etLCWsuJjtrjRBCQ805eYRHq5Lon
X3oNLdXituSHXLKvq+uChgFN/veDHKpeBnBWmoNtOQnV8fsq5NCz/WswIACeZj+xGmZsWx7fyuze
e78ZePfBAgMBAAGjggGhMIIBnTAMBgNVHRMBAf8EAjAAMA4GA1UdDwEB/wQEAwIE8DCBhAYIKwYB
BQUHAQEEeDB2MDAGCCsGAQUFBzABhiRodHRwOi8vY29tbWVyY2lhbC5vY3NwLmlkZW50cnVzdC5j
b20wQgYIKwYBBQUHMAKGNmh0dHA6Ly92YWxpZGF0aW9uLmlkZW50cnVzdC5jb20vY2VydHMvdHJ1
c3RpZGNhYTE0LnA3YzAfBgNVHSMEGDAWgBTC1ESZoHHPSFa+DI5oOFynt/dFvDAjBgNVHSAEHDAa
MAkGB2eBDAEFAwIwDQYLYIZIAYb5LwAGAgEwRQYDVR0fBD4wPDA6oDigNoY0aHR0cDovL3ZhbGlk
YXRpb24uaWRlbnRydXN0LmNvbS9jcmwvdHJ1c3RpZGNhYTE0LmNybDAfBgNVHREEGDAWgRRqYWx0
bWFuQGF1cmlzdG9yLmNvbTAdBgNVHQ4EFgQUY4JHedU4owyskKPvw4gOjSyBJZUwKQYDVR0lBCIw
IAYIKwYBBQUHAwIGCCsGAQUFBwMEBgorBgEEAYI3CgMMMA0GCSqGSIb3DQEBCwUAA4ICAQCeOjCs
cMFctL6UG8WBsFMIOHc7MpbrX7EIvO34SGVKhrbqS1RTIBQiVVWnQ4VI6qVw/n9dadUv4o1/F23s
0uXE8/lGJAGn51kkw1xHU+0PGODOTWvAQOiPhSmaXG5xM4BgleroGggumd8fHRSKFK7DIdWcMMNb
S6LpMAOUfXYzNBvcHbAcjJMHQ7N8pNXdEQDB9c6yIw4paVD6XDE5VFhLdf6749jGqSWXpyTMjXzr
PMaDyxKiNOtsUrdT/fh8+Xx84nGpwiV9PA9/cGSAPcAc/qMBgPb4Qj9met/RUvCHPWr68Zlirgx4
8W/7TTZFhXKZg3U+zCj4ASOfLJ6WT4PPoM+eLHbB402WNMFkQDmWBH4bMqUcbQWxarMxdQ/jHKTs
JIkvg+rTCbWbDm7hgJbnPEZrJEghy69Opa9+F1HB90AQmb41N1PLZytu8pCGBJufyqjzNU0eyWkH
JCwHDLFhoCENk/vujFCmsJUSh7a6ZMPSXf3PR4TPKkcgs9JBT0dyPGHEfC/Lp9ZHTGSO6zswK1Bd
dBufYi3xqHNBO/s7ft6gpNvht7oKUhVcjM7EmQCA6t2ok44PNfeG8rJZxiDv04IruCbzLFwkPczW
S5uCIuP3PWCfVtMnUPDamMVWAr4Ui/s6fy3TZbPUAPDjFRi7zpkFIKHlCS/HIHNR6Gr1lzCCBt8w
ggTHoAMCAQICEEABnXkvjN86LuUGtUHudhAwDQYJKoZIhvcNAQELBQAwTTELMAkGA1UEBhMCVVMx
EjAQBgNVBAoTCUlkZW5UcnVzdDEqMCgGA1UEAxMhSWRlblRydXN0IFB1YmxpYyBTZWN0b3IgUm9v
dCBDQSAxMB4XDTI0MDEyMjAwMDAwMFoXDTI5MDExOTIzMDAwMFowOjELMAkGA1UEBhMCVVMxEjAQ
BgNVBAoTCUlkZW5UcnVzdDEXMBUGA1UEAxMOVHJ1c3RJRCBDQSBBMTQwggIiMA0GCSqGSIb3DQEB
AQUAA4ICDwAwggIKAoICAQDoqfW8senk2X/L7Viky0ZgZYnwlxqsE/vDQWARa1i7gZ0wRJ7ZOWIb
jYDccsGFBhCb8VLx1dershozyPcOizZ1LxAhstZhpz8KvKc4bHhu1+6ZJftmrDyAELLRu1gkPS0B
vongGBinxoTNo0XwafmS67jFRtYHe2VQSLvy0t9xRUsgdEeYgCUAnKO5eRVQMmBBNhnsTFtO5FzN
mNKnuw/TDcBbOpGrQ1FSCuOZTHw3njDtZGqiRXSruX3MCpV190CefwryeGLXCsawSz2wMQZkqtjY
V9Au73Zrqg1yDVj9KGKoRnJ8cUcg1Inxs/+Bo3xcM43y2h10yDrSWFTfvPSQhUJwYKHCYJSVQLFb
eH9vxFJeLlewivaKQMGEg8PpnjevzDu8PVVzr9gkWcLubhztussqdAPF+dvyXIYJb/7l6idZkS4N
eHAsrAtcv+UF+SGzSS5F28s376Kx35LUaJeOW4hQOjSj/118F9cyYAd2WlgGdBdaK2PSvH7aANZQ
fyEhNNMzk2GP83pHXXeXy+09LkTcIlgXr2rrXepxP+WBp+Ihu4Jh5uZWQkpGUUNqKSjxIpUJ6sDI
IgGIqSY/uBFSp2ff+4OLLS3Z+XQ9gBu1Szd3kQ8PrGXAI5DXayXjM9YppsHld3OojXhoOsLdCji+
be0mAgvbNa6AaSJcT7RF3QIDAQABo4IBzDCCAcgwEgYDVR0TAQH/BAgwBgEB/wIBADAOBgNVHQ8B
Af8EBAMCAYYwgYEGCCsGAQUFBwEBBHUwczAsBggrBgEFBQcwAYYgaHR0cDovL3B1YmxpYy5vY3Nw
LmlkZW50cnVzdC5jb20wQwYIKwYBBQUHMAKGN2h0dHA6Ly92YWxpZGF0aW9uLmlkZW50cnVzdC5j
b20vcm9vdHMvcHVibGljcm9vdGNhMS5wN2MwHwYDVR0jBBgwFoAU43HgntinQtnbcZFrlJPrw6PR
FKMwXwYDVR0gBFgwVjBUBgRVHSAAMEwwSgYIKwYBBQUHAgEWPmh0dHBzOi8vc2VjdXJlLmlkZW50
cnVzdC5jb20vY2VydGlmaWNhdGVzL3BvbGljeS90cy9pbmRleC5odG1sMEYGA1UdHwQ/MD0wO6A5
oDeGNWh0dHA6Ly92YWxpZGF0aW9uLmlkZW50cnVzdC5jb20vY3JsL3B1YmxpY3Jvb3RjYTEuY3Js
MB0GA1UdDgQWBBTC1ESZoHHPSFa+DI5oOFynt/dFvDA1BgNVHSUELjAsBggrBgEFBQcDAgYIKwYB
BQUHAwQGCisGAQQBgjcKAwwGCisGAQQBgjcUAgIwDQYJKoZIhvcNAQELBQADggIBAFMQXQG7H1R8
fZipvC7h3kWPNOa2ViE5hCjProWq2fENSYznJ3aasF4pVZFqdYwUPu14DwtIKfkhaEbewXKCEz/x
oTrHf25cKaOkLvQ8mR8q1lPBNlUDbNmYUqH9ICSMO7JZE7MxGsC9FezC8bkbC4fz6UjRJAWHizEo
L8mXf4EvpCLZDmfwO4eq7Oqu2c7+KZLUbYRq2hDs5haL4NaRE3fC2XllYwwEqiHXJVW7sKk1VW3x
7vb1ipXVTMMGpytLpIg3/roD8LOj4l6VjjRBB2ZAD43R4+1kPjICSp0YcgftQZp70pFzR7hPQNR7
52aS0SolkNQkV4/+9lPBgSSY2tdhr91mK7Eb6RlZ0cgtGfowfZCn866ZtivXmf7rdp+TuzYWZrYa
sg1Khi8ZjDPyIEIxMMtcM6a7qt47JAXXOrccak7DoK457Aa3bXRaEVuNGdTVN1t/dw0EznfVcBxO
dXz/8ZL/R13vrDhB6RYSE30eyI/hjjynTXvUM8s+J30eiA012PiKZ/rjM6fhOQ/YY5CcNELFEEy3
BdN3psGfVlHIPgqDGWujWFxUh0Jw+VBU8J4IfO/mIUN0XynA0qvGg0Cu8WmyPaBGGHKV2UVdDYSj
3Oz9vRl6jAhK0FRQnBvunfboLIGuhDk1KElvpBkAqefuAIh+8Ai0dXScYTbbBaMOMYICpjCCAqIC
AQEwTjA6MQswCQYDVQQGEwJVUzESMBAGA1UEChMJSWRlblRydXN0MRcwFQYDVQQDEw5UcnVzdElE
IENBIEExNAIQQAGYpgQCdfbeJujk4J9zsTANBglghkgBZQMEAgEFAKCCASkwGAYJKoZIhvcNAQkD
MQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUxDxcNMjcwMTAyMTkxMzI3WjAvBgkqhkiG9w0BCQQx
IgQg+QlHM/EeN0uwoctjQgM8j68TR2Y55Zvytfv0R55txH4wXQYJKwYBBAGCNxAEMVAwTjA6MQsw
CQYDVQQGEwJVUzESMBAGA1UEChMJSWRlblRydXN0MRcwFQYDVQQDEw5UcnVzdElEIENBIEExNAIQ
QAGYpgQCdfbeJujk4J9zsTBfBgsqhkiG9w0BCRACCzFQoE4wOjELMAkGA1UEBhMCVVMxEjAQBgNV
BAoTCUlkZW5UcnVzdDEXMBUGA1UEAxMOVHJ1c3RJRCBDQSBBMTQCEEABmKYEAnX23ibo5OCfc7Ew
DQYJKoZIhvcNAQELBQAEggEAwFYGtKebRx+1q29g7fxYTRHpOu9+QPwTUzSbJ5IXE2L1bIiDKrAh
7o3uiaEDURsbgLj7E/acFPZlmaG2Z057QFY0tXh1++KDuPaI2WwRYZliw56xKIXjpwvnLPyAJFjg
qnp6IrRHGKh+/dJOPDH6NEU0e1An7qR+ODuiOFlOvnQnR6FFzKFsNVfE8hlnMM2evyUePW1inbt/
BmjhO1CTIpTm6VA1YDAofKziBQ0Lsa3GKm/d8Az3z9LpTXBSeijP36RW3/yqIEYG1GKWgG/ODKjB
7iIDo6HEWVqSTPJQrFDNKH6W1VwCX4pezYC/b8t0+zrZZ53uiHZRLWW3aNpSsgAAAAAAAA==
--Apple-Mail=_6AD03BAC-9EF9-4AC1-A08B-6B3C5DCEFE6C--

